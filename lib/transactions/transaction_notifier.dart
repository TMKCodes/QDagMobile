import 'dart:async';
import 'dart:math';

import 'package:collection/collection.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:logger/logger.dart';

import '../qdag/grpc/rpc.pb.dart';
import '../qdag/qdag.dart';
import '../qdag/transaction/txscript.dart';
import '../util/safe_change_notifier.dart';
import 'transaction_types.dart';
import 'node_history_state.dart';
import 'tx_cache_service.dart';

class TransactionNotifier extends SafeChangeNotifier {
  final TxCacheService cache;

  QdagApiService get api => cache.api;
  Logger get log => cache.log;

  var loadedTxs = IList<Tx>();
  bool get hasMore => loadedTxs.length < cache.txCount;

  var pendingTxs = IList<Tx>();

  bool _loading = false;
  bool get loading => _loading;
  String? _lastLoadedTxId;

  bool _firstLoad = true;
  bool get firstLoad => _firstLoad;

  /// How far history was read from the node, kept between runs.
  final NodeHistoryStore? historyStore;

  TransactionNotifier({required this.cache, this.historyStore});

  Future<void> ensureInitialLoad({int count = 20}) async {
    if (disposed) {
      return;
    }
    if (loadedTxs.isEmpty && hasMore && !_loading) {
      await loadMore(count);
    }
  }

  /// Fetch tx ids for wallet addresses and store them in the index.
  ///
  /// This is designed to be called when a wallet is opened so the history list
  /// can page in transactions even if balances didn't change.
  Future<void> syncHistoryForAddresses(
    Iterable<String> addresses, {
    int warmPageSize = 50,
    int pageSize = 500,
    int concurrency = 8,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) async {
    final addrList =
        addresses.where((a) => a.isNotEmpty).toList(growable: false);
    if (addrList.isEmpty || disposed) {
      return;
    }

    if (api.nodeHistory case final history?) {
      return _syncFromNode(history, addrList);
    }

    final beforeCount = cache.txCount;
    log.d(
      'History sync: start (addresses=${addrList.length}, beforeTxCount=$beforeCount)',
    );

    // 1) Warm-start: only fetch the first page for addresses that have any txs.
    for (final batch in addrList.slices(concurrency)) {
      if (disposed) {
        return;
      }

      final pages = await Future.wait(batch.map((address) async {
        try {
          final remoteCount = await api.getTxCountForAddress(
            address,
            retryCount: retryCount,
            retryDelay: retryDelay,
          );
          if (remoteCount <= 0) {
            return const <ApiTxId>[];
          }

          final limit = remoteCount < warmPageSize ? remoteCount : warmPageSize;
          return await api.getTxIdsForAddressPage(
            address,
            limit: limit,
            offset: 0,
            retryCount: retryCount,
            retryDelay: retryDelay,
          );
        } catch (e, st) {
          log.e('History sync: warm page failed for $address',
              error: e, stackTrace: st);
          return const <ApiTxId>[];
        }
      }));

      final warmIds = pages.expand((e) => e).toList(growable: false);
      if (warmIds.isNotEmpty) {
        await cache.addWalletTxIds(warmIds);
      }
    }

    if (disposed) {
      return;
    }

    if (cache.txCount != beforeCount) {
      notifyListeners();
    }

    // Kick an initial page load now that ids exist.
    await ensureInitialLoad(count: 20);

    // 2) Full sync: paginate all tx ids per address.
    for (final address in addrList) {
      if (disposed) {
        return;
      }

      int remoteCount;
      try {
        remoteCount = await api.getTxCountForAddress(
          address,
          retryCount: retryCount,
          retryDelay: retryDelay,
        );
      } catch (e, st) {
        log.e('History sync: failed to get txCount for $address',
            error: e, stackTrace: st);
        continue;
      }

      if (remoteCount <= 0) {
        continue;
      }

      for (var offset = 0; offset < remoteCount; offset += pageSize) {
        if (disposed) {
          return;
        }

        final limit = (remoteCount - offset) < pageSize
            ? (remoteCount - offset)
            : pageSize;

        try {
          final txPage = await api.getTxIdsForAddressPage(
            address,
            limit: limit,
            offset: offset,
            retryCount: retryCount,
            retryDelay: retryDelay,
          );
          if (txPage.isEmpty) {
            break;
          }

          final prevCount = cache.txCount;
          await cache.addWalletTxIds(txPage);
          if (cache.txCount != prevCount) {
            notifyListeners();
          }
        } catch (e, st) {
          log.e('History sync: page failed for $address (offset=$offset)',
              error: e, stackTrace: st);
          break;
        }
      }
    }

    log.d('History sync: done (txCount=${cache.txCount})');
  }

  final _nodeAddresses = <String>{};
  Future<void>? _nodeSync;
  bool _nodeSyncAgain = false;

  /// Every address seen in the transactions read from the node.
  final _nodeUsedAddresses = <String>{};

  /// Reads the history of [addresses] from the node: all it still has for
  /// addresses not read before, and what is new since for the others.
  ///
  /// The node searches for many addresses as fast as for one, so requests
  /// that come in during a search are answered together by the next one.
  Future<void> _syncFromNode(NodeHistory history, Iterable<String> addresses) {
    _nodeAddresses.addAll(addresses);
    if (_nodeSync case final running?) {
      _nodeSyncAgain = true;
      return running;
    }
    return _nodeSync = () async {
      try {
        do {
          _nodeSyncAgain = false;
          await api.track(_readNodeHistory(history, _nodeAddresses.toSet()));
        } while (_nodeSyncAgain && !disposed);
      } catch (e, st) {
        log.e('Failed to read history from the node', error: e, stackTrace: st);
      } finally {
        _nodeSync = null;
      }
    }();
  }

  Future<void> _readNodeHistory(
    NodeHistory history,
    Set<String> addresses,
  ) async {
    final state = historyStore?.load() ?? NodeHistoryState.empty;
    final tip = await history.tipBlueScore();
    final known = addresses.where(state.covers).toSet();

    Future<void> read(Set<String> addresses, {int? downTo}) async {
      final pages = history.walk(
        addresses,
        downTo: downTo,
        isCancelled: () => disposed,
      );
      await for (final page in pages) {
        // The mempool's transactions are shown from its own notifications.
        final accepted = page.where((tx) => tx.isAccepted).toList();
        if (disposed || accepted.isEmpty) {
          continue;
        }
        for (final tx in accepted) {
          _nodeUsedAddresses.addAll(tx.addresses);
        }
        await _storeAccepted(accepted);
      }
    }

    // What is new comes first, then the long search for new addresses.
    if (known.isNotEmpty) {
      await read(known, downTo: state.resumeBlueScore(tip));
    }
    final unread = addresses.difference(known);
    if (unread.isNotEmpty) {
      await read(unread);
    }
    // A search that was cut short has to be made again.
    if (!disposed && (unread.isNotEmpty || state.isOutdatedAt(tip))) {
      await historyStore?.save(state.withRead(addresses, tip));
    }
  }

  Future<void> updatePendingTxs(Iterable<ApiTransaction> pendingTxs) async {
    if (pendingTxs.isEmpty) {
      this.pendingTxs = this.pendingTxs.clear();
    } else {
      final txs = await cache.txsForApiTxs(pendingTxs);
      this.pendingTxs = txs.toIList();
    }

    notifyListeners();
  }

  Future<void> addWalletTx(ApiTransaction apiTx) async {
    if (cache.isWalletTxId(apiTx.transactionId)) {
      return;
    }

    log.d('Adding wallet transaction ${apiTx.transactionId}');

    final tx = await cache.addWalletTx(apiTx);
    loadedTxs = loadedTxs.insert(0, tx);

    notifyListeners();
  }

  /// Adds a transaction this wallet just sent, as built and signed here, so
  /// it shows at once and with its amounts, however far behind the explorer
  /// is. The change of the wallet's coins then marks it accepted.
  Future<void> addSentTx(Transaction tx, {required String txId}) async {
    if (tx.inputs.isEmpty) {
      return;
    }
    final prefix = tx.inputs.first.address.prefix;
    final apiTx = ApiTransaction(
      transactionId: txId,
      blockTime: DateTime.now().toUtc().millisecondsSinceEpoch,
      isAccepted: false,
      inputs: [
        for (final (index, input) in tx.inputs.indexed)
          ApiTxInput(
            transactionId: txId,
            index: index,
            previousOutpointHash: input.previousOutpoint.transactionId,
            previousOutpointIndex: BigInt.from(input.previousOutpoint.index),
            signatureScript: input.signatureScript.hex,
            sigOpCount: BigInt.from(input.sigOpCount),
            previousOutpointAddress: input.address.encoded,
            previousOutpointAmount: input.utxoEntry.amount.toInt(),
          ),
      ],
      outputs: [
        for (final (index, output) in tx.outputs.indexed)
          ApiTxOutput(
            transactionId: txId,
            index: index,
            amount: output.value.toInt(),
            scriptPublicKey: output.scriptPublicKey.scriptPublicKey.hex,
            scriptPublicKeyAddress:
                extractScriptPublicKeyAddress(output.scriptPublicKey, prefix)
                        ?.encoded ??
                    '',
            scriptPublicKeyType: '',
          ),
      ],
    );
    try {
      await addWalletTx(apiTx);
    } catch (e, st) {
      log.e('Failed to add sent transaction', error: e, stackTrace: st);
    }
  }

  /// Adds the transactions behind [changes] of the wallet's coins, or marks
  /// them accepted, straight from the node: an explorer can be behind.
  Future<void> followCoinChanges(
    NodeHistory node,
    UtxosChangedNotificationMessage changes,
  ) async {
    try {
      final found = node.behindCoinChanges(
        changes,
        isCancelled: () => disposed,
      );
      await for (final txs in found) {
        await _storeAccepted(txs);
      }
    } catch (e, st) {
      log.w('Could not read new transactions from the node',
          error: e, stackTrace: st);
      if (!disposed) {
        await fetchNewTxsForAddresses(
          changes.added.followedBy(changes.removed).map((e) => e.address).toSet(),
        );
      }
    }
  }

  Future<void> _storeAccepted(List<ApiTransaction> txs) async {
    if (disposed || txs.isEmpty) {
      return;
    }
    await cache.cacheWalletTxs(txs);
    loadedTxs = await _loadTxs(count: max(loadedTxs.length, 20));
    _lastLoadedTxId = loadedTxs.lastOrNull?.id;
    _firstLoad = false;
    notifyListeners();
  }

  Future<void> fetchNewTxsForAddresses(Iterable<String> addresses) async {
    if (api.nodeHistory case final history?) {
      return _syncFromNode(history, addresses);
    }
    final apiTxs = <ApiTransaction>[];
    try {
      for (final address in addresses) {
        final txsForAddress = await api.getTxsForAddress(
          address,
          pageSize: 20,
          maxPages: 100,
          shouldLoadMore: (txs) {
            return !cache.isWalletTxId(txs.last.transactionId);
          },
        );
        apiTxs.addAll(txsForAddress);
      }
    } catch (e) {
      log.e('Failed to update transactions', error: e);
    }

    if (apiTxs.isEmpty) {
      return;
    }

    try {
      final newTxs = await cache.cacheWalletTxs(apiTxs);

      loadedTxs = await _loadTxs(count: loadedTxs.length + newTxs.length);
      _lastLoadedTxId = loadedTxs.lastOrNull?.id;

      notifyListeners();
    } catch (e) {
      log.e('Failed to update transactions', error: e);
    }
  }

  Future<IList<Tx>> _loadTxs({String? startId, int count = 10}) async {
    final it = await cache.getWalletTxsAfter(txId: startId, count: count);
    final txs = it.toIList();

    return txs;
  }

  Future<void> loadMore([int count = 10]) async {
    if (_loading || !hasMore) {
      return;
    }
    _loading = true;
    _firstLoad = loadedTxs.isEmpty;
    try {
      final txs = await _loadTxs(startId: _lastLoadedTxId, count: count);

      loadedTxs = loadedTxs.addAll(txs);
      _lastLoadedTxId = txs.lastOrNull?.id ?? _lastLoadedTxId;

      notifyListeners();
    } catch (e) {
      log.e(e);
    }
    _loading = false;
  }

  Future<void> checkForMissingTxs(Iterable<String> txIds) async {
    // The search by address finds all that the node has.
    if (txIds.isEmpty || api.nodeHistory != null) {
      return;
    }

    final missingTxs = <String>{};
    for (final txId in txIds) {
      if (!cache.isWalletTxId(txId)) {
        missingTxs.add(txId);
      }
    }
    if (missingTxs.isEmpty) {
      return;
    }

    try {
      final txs = await api.getTxsWithIds(missingTxs);
      if (txs.isEmpty) {
        return;
      }
      await cache.cacheWalletTxs(txs);
      await reload();
    } catch (e) {
      log.e('Failed to load transactions for wallet UTXOs', error: e);
    }
  }

  Future<void> reload() async {
    if (_loading) {
      return;
    }
    _loading = true;
    _firstLoad = loadedTxs.isEmpty;
    try {
      // At least a page: the first transactions may just have been stored.
      loadedTxs = await _loadTxs(count: max(loadedTxs.length, 20));
      _lastLoadedTxId = loadedTxs.lastOrNull?.id;

      notifyListeners();
    } catch (e) {
      log.e(e);
    }
    _loading = false;
  }

  Future<IList<String>> refreshWalletTxs({
    required IMap<String, BigInt> balances,
    required IList<String> pendingAddresses,
  }) async {
    if (api.nodeHistory case final history?) {
      await _syncFromNode(history, {...balances.keys, ...pendingAddresses});
      return pendingAddresses.where(_nodeUsedAddresses.contains).toIList();
    }
    if (_loading) {
      return IList();
    }
    _loading = true;

    final refreshAddresses = <String>{};

    try {
      final cachedBalances = await cache.getCachedBalances();

      for (final address in pendingAddresses) {
        final balance = balances[address] ?? BigInt.zero;
        final cached = cachedBalances[address] ?? (BigInt.zero, 0);

        if (balance == cached.$1 &&
            (balance != BigInt.zero || cached.$2 != 0)) {
          continue;
        }

        final txCount = await api.getTxCountForAddress(address);
        if (txCount != cached.$2) {
          refreshAddresses.add(address);
        }
      }

      if (refreshAddresses.isNotEmpty) {
        await fetchNewTxsForAddresses(refreshAddresses);
      }
    } catch (e) {
      log.e(e);
    }
    _loading = false;

    return refreshAddresses.toIList();
  }
}
