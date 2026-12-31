import 'dart:async';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:logger/logger.dart';

import '../database/boxes.dart';
import '../qdag/qdag.dart';
import 'transaction_types.dart';
import 'tx_cache_index.dart';

typedef OutpointResolver = (String address, int amount)? Function(
  String txId,
  int index,
);

class TxCacheService {
  // Index of transaction ids ordered by timestamp
  final TxCacheIndex _txIndex;

  // Wallet transactions with cached input addresses and amounts
  final LazyTypedBox<Tx> txBox;

  // A cache of transactions that are currently loaded in memory
  final memCache = <String, ApiTransaction>{};

  late QdagApiService api;
  final Logger log;

  // Optional resolver to map a previous outpoint (txId, index) to (address, amount)
  // using local wallet data (e.g., current UTXO set). Helps when the API/cache
  // doesn't have the parent transaction available yet.
  OutpointResolver? resolveOutpoint;

  int get txCount => _txIndex.length;

  TxCacheService({
    required IndexedTypedBox<TxIndex> txIndexBox,
    required this.txBox,
    required this.log,
  }) : _txIndex = TxCacheIndex(txIndexBox);

  Future<void> _cacheInputsFor(Iterable<ApiTransaction> txs) async {
    final missingIds = <String>{};
    for (final tx in txs) {
      for (final input in tx.inputs) {
        if (input.previousOutpointAmount != null &&
            input.previousOutpointAddress != null) {
          continue;
        }
        final hash = input.previousOutpointHash;
        if (!memCache.containsKey(hash)) {
          missingIds.add(hash);
        }
      }
    }

    if (missingIds.isEmpty) {
      return;
    }

    final cachedIds = <String>{};
    for (final inputId in missingIds) {
      if (_txIndex.contains(inputId)) {
        final tx = await txBox.tryGet(inputId);
        if (tx != null) {
          memCache[inputId] = tx.apiTx;
          cachedIds.add(inputId);
        }
      }
    }

    missingIds.removeAll(cachedIds);
    if (missingIds.isEmpty) {
      return;
    }
    // An explorer that is down or behind must not keep a transaction the node
    // reported out of the history; its inputs resolve from wallet data, or
    // stay unknown until a later refresh.
    try {
      final extraTxs = await api.getTxsWithIds(missingIds);
      memCache.addEntries(extraTxs.map((e) => MapEntry(e.transactionId, e)));
    } catch (e) {
      log.w('Could not fetch input transactions: $e');
    }
  }

  /// [tx] with what the cache already knows of it and [tx] lacks: an
  /// explorer that lags behind the node knows less, and must not erase that
  /// the node accepted the transaction, or the inputs the wallet resolved.
  Future<Tx> _mergeWithCached(Tx tx) async {
    final cached = await txBox.tryGet(tx.id);
    if (cached == null) {
      return tx;
    }
    var apiTx = tx.apiTx;
    final cachedApiTx = cached.apiTx;
    if (cachedApiTx.isAccepted && !apiTx.isAccepted) {
      apiTx = apiTx.copyWith(
        isAccepted: true,
        acceptingBlockHash: cachedApiTx.acceptingBlockHash,
        acceptingBlockBlueScore: cachedApiTx.acceptingBlockBlueScore,
      );
    }
    if (apiTx.blockTime == 0) {
      apiTx = apiTx.copyWith(blockTime: cachedApiTx.blockTime);
    }
    final inputData = [
      for (final (index, input) in tx.inputData.indexed)
        input ??
            (index < cached.inputData.length ? cached.inputData[index] : null),
    ];
    return tx.copyWith(apiTx: apiTx, inputData: inputData);
  }

  // Builds a Tx object from an ApiTransaction object using cached input txs
  Tx _txForApiTx(ApiTransaction apiTx, {int? lastUpdate}) {
    final inputs = apiTx.inputs.map((input) {
      // use new available input amount and address from apiTx
      if (input.previousOutpointAmount != null &&
          input.previousOutpointAddress != null) {
        return TxInputData(
          address: input.previousOutpointAddress!,
          amount: input.previousOutpointAmount!,
        );
      }

      final inputTx = memCache[input.previousOutpointHash];
      if (inputTx == null) {
        // Try resolving from local wallet data if available
        final resolved = resolveOutpoint?.call(
          input.previousOutpointHash,
          input.previousOutpointIndex.toInt(),
        );
        if (resolved != null) {
          return TxInputData(address: resolved.$1, amount: resolved.$2);
        }

        log.w('Missing input tx for $input');
        return null;
      }

      final outpointIndex = input.previousOutpointIndex.toInt();
      final outpoint = inputTx.outputs[outpointIndex];
      return TxInputData(
        address: outpoint.scriptPublicKeyAddress,
        amount: outpoint.amount,
      );
    }).toList();

    final tx = Tx(
      apiTx: apiTx,
      inputData: inputs,
      lastUpdate: lastUpdate ?? _refreshTimestamp,
    );

    return tx;
  }

  Future<Iterable<Tx>> txsForApiTxs(Iterable<ApiTransaction> apiTxs) async {
    await _cacheInputsFor(apiTxs);

    final txs = apiTxs.map(_txForApiTx);

    return txs;
  }

  Future<List<Tx>> cacheWalletTxs(Iterable<ApiTransaction> apiTxs) async {
    memCache.addEntries(apiTxs.map((e) => MapEntry(e.transactionId, e)));

    final txs = [
      for (final tx in await txsForApiTxs(apiTxs)) await _mergeWithCached(tx),
    ];

    final txIndexes = txs.map(
      (tx) => TxIndex(
        txId: tx.id,
        blockTime: tx.apiTx.blockTime,
      ),
    );

    await _txIndex.addAll(txIndexes);

    await txBox.setAll(Map.fromEntries(
      txs.map((tx) => MapEntry(tx.id, tx)),
    ));

    return txs;
  }

  Future<void> addWalletTxIds(Iterable<ApiTxId> apiTxIds) async {
    await _txIndex.addAll(apiTxIds.map(
      (e) => TxIndex(
        txId: e.transactionId,
        blockTime: e.blockTime ?? 0,
      ),
    ));
  }

  bool isWalletTxId(String id) {
    return _txIndex.contains(id);
  }

  void addToMemcache(ApiTransaction apiTx) {
    memCache[apiTx.transactionId] = apiTx;
  }

  Future<Tx> addWalletTx(ApiTransaction apiTx) async {
    addToMemcache(apiTx);

    await _cacheInputsFor([apiTx]);

    final tx = await _mergeWithCached(_txForApiTx(apiTx));

    await txBox.set(tx.id, tx);

    final txIndex = TxIndex(txId: tx.id, blockTime: tx.apiTx.blockTime);
    await _txIndex.add(txIndex);

    return tx;
  }

  int get _refreshTimestamp => DateTime.now().toUtc().millisecondsSinceEpoch;

  bool _needsRefresh(Tx tx) {
    final delta = Duration(seconds: 100).inMilliseconds;
    final now = _refreshTimestamp;
    final notFresh = now > tx.lastUpdate + 3000;
    final needsRefresh = tx.lastUpdate < tx.apiTx.blockTime + delta;
    // An explorer that lags past the first 100 seconds still reports the
    // transaction as unaccepted; look again, less often, for a day.
    final unaccepted = !tx.apiTx.isAccepted &&
        now > tx.lastUpdate + 30000 &&
        now < tx.apiTx.blockTime + Duration(days: 1).inMilliseconds;
    return (notFresh && needsRefresh) || unaccepted;
  }

  Future<Iterable<Tx>> getWalletTxsAfter({String? txId, int count = 10}) async {
    final txs = <Tx?>[];
    final missingTxIds = <String, int>{};
    for (final index in _txIndex.indexAfter(txId).take(count)) {
      final tx = await txBox.tryGet(index.txId);
      if (tx == null || _needsRefresh(tx)) {
        missingTxIds[index.txId] = txs.length;
      }
      txs.add(tx);
    }
    if (missingTxIds.isNotEmpty) {
      // Without the explorer, show what is cached.
      List<ApiTransaction> missingTxs = const [];
      try {
        missingTxs = await api.getTxsWithIds(missingTxIds.keys);
      } catch (e) {
        log.w('Could not refresh transactions: $e');
      }
      for (final tx in missingTxs) {
        final index = missingTxIds[tx.transactionId];
        if (index == null) {
          log.e('Missing tx index for ${tx.transactionId}');
          continue;
        }
        txs[index] = await addWalletTx(tx);
      }
    }

    return txs.whereType<Tx>();
  }

  // Returns cached balances and tx count for each address
  Future<Map<String, (BigInt, int)>> getCachedBalances() async {
    final balanceMap = <String, (BigInt, int)>{};

    for (final id in _txIndex.txIds) {
      final tx = await txBox.tryGet(id);
      if (tx == null || tx.apiTx.isAccepted == false) {
        continue;
      }

      for (final output in tx.apiTx.outputs) {
        balanceMap.update(
          output.scriptPublicKeyAddress,
          (value) => (value.$1 + BigInt.from(output.amount), value.$2),
          ifAbsent: () => (BigInt.from(output.amount), 0),
        );
      }
      for (final input in tx.inputData) {
        if (input == null) {
          continue;
        }
        balanceMap.update(
          input.address,
          (value) => (value.$1 - BigInt.from(input.amount), value.$2),
          ifAbsent: () => (BigInt.from(-input.amount), 0),
        );
      }

      final addresses = Set.of(
        tx.apiTx.outputs
            .map((e) => e.scriptPublicKeyAddress)
            .followedBy(tx.inputData.mapNotNull((e) => e?.address)),
      );
      for (final address in addresses) {
        balanceMap.update(
          address,
          (value) => (value.$1, value.$2 + 1),
          ifAbsent: () => (BigInt.zero, 1),
        );
      }
    }
    return balanceMap;
  }
}
