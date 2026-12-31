import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_providers.dart';
import '../database/boxes.dart';
import '../qdag/qdag.dart';
import '../wallet/wallet_types.dart';
import 'node_history_state.dart';
import 'transaction_notifier.dart';
import 'transaction_types.dart';
import 'tx_cache_service.dart';
import 'recent_outpoints_provider.dart';

final _txBoxProvider =
    Provider.autoDispose.family<LazyTypedBox<Tx>, WalletInfo>((ref, wallet) {
  final db = ref.watch(dbProvider);
  final networkId = ref.watch(networkIdProvider);
  final repository = ref.watch(boxInfoRepositoryProvider);
  final boxInfo = repository.getBoxInfo(wallet.wid, networkId);
  final txBoxKey = boxInfo.tx.boxKey;
  return db.getLazyTypedBox<Tx>(txBoxKey);
});

final _txIndexBoxProvider = Provider.autoDispose
    .family<IndexedTypedBox<TxIndex>, WalletInfo>((ref, wallet) {
  final db = ref.watch(dbProvider);
  final networkId = ref.watch(networkIdProvider);
  final repository = ref.watch(boxInfoRepositoryProvider);
  final boxInfo = repository.getBoxInfo(wallet.wid, networkId);
  final txIndexBoxKey = boxInfo.txIndex.boxKey;
  return db.getIndexedTypedBox<TxIndex>(txIndexBoxKey);
});

final txCacheServiceProvider =
    Provider.autoDispose.family<TxCacheService, WalletInfo>((ref, wallet) {
  final txIndexBox = ref.watch(_txIndexBoxProvider(wallet));
  final txBox = ref.watch(_txBoxProvider(wallet));
  final log = ref.watch(loggerProvider);

  final txCache = TxCacheService(
    txIndexBox: txIndexBox,
    txBox: txBox,
    log: log,
  );

  // Provide a lightweight resolver for previous outpoint data using the current
  // wallet UTXO set to avoid transient "Missing input tx" logs when parents
  // aren't in cache yet.
  txCache.resolveOutpoint = (String txId, int index) {
    // 1) Check recently-spent outpoints cache first
    final recent = ref.read(recentOutpointsProvider);
    final recentHit = recent['$txId:$index'];
    if (recentHit != null) {
      return recentHit;
    }

    // 2) Fallback to current UTXO set
    final utxo = ref.read(utxoNotifierProvider).utxoFor(txId, index);
    if (utxo == null) {
      return null;
    }
    // Amount in sompi; TxInputData expects int
    return (utxo.address, utxo.utxoEntry.amount.toInt());
  };

  ref.listen(
    QdagApiServiceProvider,
    (_, api) => txCache.api = api,
    fireImmediately: true,
  );

  return txCache;
});

final txNotifierForWalletProvider = ChangeNotifierProvider.autoDispose
    .family<TransactionNotifier, WalletInfo>((ref, wallet) {
  final service = ref.watch(txCacheServiceProvider(wallet));
  final log = ref.watch(loggerProvider);

  final notifier = TransactionNotifier(
    cache: service,
    historyStore: NodeHistoryStore(
      ref.watch(settingsRepositoryProvider),
      wid: wallet.wid,
      networkId: ref.watch(networkIdProvider),
    ),
  );
  notifier.loadMore();

  // When opening a wallet, balances may not change (cached == remote), which
  // means `lastBalanceChangesProvider` can be empty and we never discover tx ids.
  // Seed tx ids from all wallet addresses so history can render immediately.
  var historySyncTriggered = false;
  ref.listen(historyAddressesProvider, (_, next) {
    if (historySyncTriggered || next.isEmpty) {
      return;
    }
    historySyncTriggered = true;
    log.d('Initial tx history sync: ${next.length} addresses');
    unawaited(notifier.syncHistoryForAddresses(next));
  }, fireImmediately: true);

  // UTXOs can appear before their transactions are in the local cache.
  ref.listen(utxoListProvider, (_, utxos) {
    notifier.checkForMissingTxs(
      utxos.take(100).map((utxo) => utxo.outpoint.transactionId),
    );
  }, fireImmediately: true);

  // Read the transactions behind each change of the wallet's coins.
  final followed = <String, DateTime>{};
  ref.listen(utxosChangedProvider, (_, next) {
    if (next.asData?.value case final changes? when !next.isLoading) {
      final now = DateTime.now();
      for (final entry in changes.added.followedBy(changes.removed)) {
        followed[entry.address] = now;
      }
      final node = NodeHistory(ref.read(qdagClientProvider));
      unawaited(notifier.followCoinChanges(node, changes));
    }
  });

  // Changes the node did not report, such as while the app was closed or
  // disconnected, show as a different balance. The first one after connecting
  // can hide such a change behind a reported one, so it always counts.
  var connected = true;
  ref.listen(qdagClientProvider, (_, __) => connected = true);
  ref.listen(lastBalanceChangesProvider, (_, next) {
    if (next.isEmpty) {
      return;
    }
    final since = DateTime.now().subtract(const Duration(seconds: 10));
    followed.removeWhere((_, time) => time.isBefore(since));
    final addresses = connected
        ? next.keys.toList()
        : next.keys.where((a) => !followed.containsKey(a)).toList();
    connected = false;
    if (addresses.isNotEmpty) {
      notifier.fetchNewTxsForAddresses(addresses);
    }
  }, fireImmediately: true);

  // Update pending transactions
  ref.listen(pendingTxsProvider, (_, next) {
    if (next.asData?.value case final pendingTxs?) {
      notifier.updatePendingTxs(pendingTxs);
    }
  });

  ref.onDispose(() {
    notifier.disposed = true;
  });

  return notifier;
});

final txNotifierProvider = Provider.autoDispose((ref) {
  final wallet = ref.watch(walletProvider);
  final txNotifier = ref.watch(txNotifierForWalletProvider(wallet));
  return txNotifier;
});

final txConfirmationStatusProvider =
    Provider.autoDispose.family<TxState, TxItem>((ref, txItem) {
  final blueScore = ref.watch(virtualSelectedParentBlueScoreProvider);

  final tx = txItem.tx;
  if (txItem.pending) {
    return TxState.pending();
  }
  final kNoConfirmations = BigInt.from(100);
  final txBlueScore = tx.apiTx.acceptingBlockBlueScore;

  if (!tx.apiTx.isAccepted || txBlueScore == null) {
    return const TxState.unconfirmed();
  }

  final confirmations = blueScore - BigInt.from(txBlueScore);
  if (confirmations >= kNoConfirmations) {
    return const TxState.confirmed();
  }

  return TxState.confirming(confirmations);
});
