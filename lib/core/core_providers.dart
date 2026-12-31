import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_providers.dart';
import '../app_styles.dart';
import '../chain_state/chain_state.dart';
import '../database/database.dart';
import '../qdag/grpc/rpc.pb.dart';
import '../qdag/qdag.dart';
import '../main_card/main_card_notifier.dart';
import '../main_card/main_card_state.dart';
import '../util/auth_util.dart';
import '../util/biometrics.dart';
import '../util/hapticutil.dart';
import '../util/sharedprefsutil.dart';
import '../util/vault.dart';

final timeProvider = StreamProvider.autoDispose<DateTime>((ref) {
  return Stream.periodic(
    const Duration(seconds: 10),
    (ticker) => DateTime.now(),
  );
});

final lastUpdateProvider = Provider.autoDispose<DateTime>((ref) {
  ref.watch(virtualDaaScoreProvider);
  return DateTime.now();
});

final inBackgroundProvider = StateProvider<bool>((ref) => false);

final networkErrorProvider = Provider.autoDispose<bool>((ref) {
  final inBackground = ref.watch(inBackgroundProvider);
  final lastUpdate = ref.watch(lastUpdateProvider);
  final timer = ref.watch(timeProvider).asData?.value ?? DateTime.now();
  if (inBackground) {
    return false;
  }
  return timer.difference(lastUpdate) > Duration(seconds: 5);
});

/// Delay before reconnect attempt [attempt] (0-based): 5 s, doubling up to a
/// minute.
Duration nodeReconnectDelay(int attempt) =>
    Duration(seconds: (5 << attempt.clamp(0, 4)).clamp(5, 60));

/// Whether a quiet node connection needs rebuilding, given the DAA score the
/// node reports now ([nodeScore], null when it didn't answer), the last one
/// its notifications delivered, and the one the previous check saw.
///
/// A quiet chain sends no notifications, so only a node that doesn't answer,
/// or a chain that moved on between two checks without a notification, means
/// the connection is broken. One check isn't enough: the delivered score can
/// be a stale one from the last session.
bool nodeConnectionBroken({
  required BigInt? nodeScore,
  required BigInt deliveredScore,
  required BigInt? previousCheckScore,
}) {
  if (nodeScore == null) {
    return true;
  }
  if (previousCheckScore == null) {
    return false;
  }
  final known =
      deliveredScore > previousCheckScore ? deliveredScore : previousCheckScore;
  return nodeScore > known;
}

/// Rebuilds the node connection when it has broken, so balance and UTXO
/// streams resume after a network drop without a pull to refresh.
final nodeReconnectProvider = Provider.autoDispose<void>((ref) {
  var attempt = 0;
  Timer? timer;
  BigInt? checkedScore;

  Future<BigInt?> nodeScore() async {
    try {
      final info = await ref
          .read(qdagClientProvider)
          .getBlockDagInfo()
          .timeout(const Duration(seconds: 10));
      return info.virtualDaaScore.toUnsignedBigInt();
    } catch (_) {
      return null;
    }
  }

  void schedule(Duration delay) {
    timer?.cancel();
    timer = Timer(delay, () async {
      if (!ref.read(networkErrorProvider)) {
        // Wait for the next network error to start over.
        timer = null;
        return;
      }
      final score = await nodeScore();
      if (!nodeConnectionBroken(
        nodeScore: score,
        deliveredScore: ref.read(lastKnownVirtualDaaScoreProvider),
        previousCheckScore: checkedScore,
      )) {
        // The chain is just quiet; look again later.
        checkedScore = score;
        schedule(const Duration(seconds: 15));
        return;
      }
      attempt++;
      checkedScore = null;
      ref.read(loggerProvider).w('Node connection lost, reconnecting '
          '(attempt $attempt)');
      ref.invalidate(qdagClientProvider);
      schedule(nodeReconnectDelay(attempt));
    });
  }

  ref.listen<bool>(networkErrorProvider, (_, error) {
    if (error && timer == null) {
      schedule(nodeReconnectDelay(0));
    }
  });
  // Only a DAA score from the node proves the connection works again.
  ref.listen(virtualDaaScoreProvider, (_, next) {
    if (next.hasValue && !next.isLoading) {
      attempt = 0;
      checkedScore = null;
      timer?.cancel();
      timer = null;
    }
  });

  ref.onDispose(() => timer?.cancel());
});

final dbProvider = StateProvider((ref) => Database());

final stylesProvider = Provider((ref) {
  final theme = ref.watch(themeProvider);
  return AppStyles(theme);
});

final blockExplorerProvider = Provider((ref) {
  final settings = ref.watch(blockExplorerSettingsProvider);
  final networkId = ref.watch(networkIdProvider);
  return settings.explorerForNetwork(networkId);
});

final sharedPrefsProvider =
    Provider<SharedPreferences>((ref) => throw UnimplementedError());

final hapticUtilProvider = Provider((ref) => const HapticUtil());
final authUtilProvider = Provider((ref) => AuthUtil(ref));
final biometricUtilProvider = Provider((ref) => BiometricUtil());
final vaultProvider = Provider((ref) => Vault());
final sharedPrefsUtilProvider = Provider((ref) {
  final sharedPrefs = ref.watch(sharedPrefsProvider);
  return SharedPrefsUtil(sharedPrefs);
});
final loggerProvider = Provider(
  (ref) => Logger(
    printer: PrettyPrinter(),
    //filter: ProductionFilter(),
  ),
);

final networkProvider = Provider((ref) {
  final config = ref.watch(qdagNodeConfigProvider);
  return config.network;
});

final networkIdProvider = Provider((ref) {
  final config = ref.watch(qdagNodeConfigProvider);
  return config.networkId;
});

final addressPrefixProvider = Provider((ref) {
  final network = ref.watch(networkProvider);
  final prefix = addressPrefixForNetwork(network);

  return prefix;
});

/// Transaction history comes from the network's explorer when the user has set
/// one, and from the node otherwise.
final _qdagApiProvider = Provider<QdagApi>((ref) {
  final explorer = ref.watch(blockExplorerProvider);
  return explorer != null
      ? QdagApiExplorer(explorer.apiUrl)
      : QdagApiNode(ref.watch(qdagClientProvider));
});

final QdagApiServiceProvider = Provider<QdagApiService>((ref) {
  final api = ref.watch(_qdagApiProvider);
  return QdagApiService(api, onResult: (succeeded) {
    final failed = ref.read(explorerFetchFailedProvider.notifier);
    if (failed.state == succeeded) {
      failed.state = !succeeded;
    }
  });
});

/// Whether the explorer's last history request failed, retries included.
final explorerFetchFailedProvider = StateProvider<bool>((ref) => false);

/// Whether a node whose chain has reached [chainTime] is up to date.
///
/// A node without peers always reports that it is not synced, also when it is
/// the only one of a test network and its chain is current. So the time of its
/// chain counts too: one that is catching up is far behind the clock.
bool nodeIsCurrent({
  required bool reportsSynced,
  required DateTime chainTime,
  required DateTime now,
}) =>
    reportsSynced || now.difference(chainTime) < const Duration(minutes: 10);

DateTime chainTimeOf(GetBlockDagInfoResponseMessage dagInfo) =>
    DateTime.fromMillisecondsSinceEpoch(dagInfo.pastMedianTime.toInt());

/// Whether the node has synced with the network, checked every minute and on
/// refresh; null while it doesn't answer.
final nodeSyncedProvider = StreamProvider.autoDispose<bool?>((ref) async* {
  final client = ref.watch(qdagClientProvider);
  ref.watch(remoteRefreshProvider);
  if (ref.watch(inBackgroundProvider)) {
    return;
  }
  while (true) {
    try {
      final info = await client.getInfo();
      final dagInfo = await client.getBlockDagInfo();
      yield nodeIsCurrent(
        reportsSynced: info.isSynced,
        chainTime: chainTimeOf(dagInfo),
        now: DateTime.now(),
      );
    } catch (_) {
      yield null;
    }
    await Future.delayed(const Duration(minutes: 1));
  }
});

/// How current the explorer's index is, checked every minute and on refresh.
final explorerHealthProvider =
    StreamProvider.autoDispose<ExplorerHealth>((ref) async* {
  final api = ref.watch(QdagApiServiceProvider);
  ref.watch(remoteRefreshProvider);
  if (ref.watch(inBackgroundProvider)) {
    return;
  }
  while (true) {
    yield await api.getHealth();
    await Future.delayed(const Duration(minutes: 1));
  }
});

/// Opens a new connection to the selected node. The caller closes it.
final openNodeClientProvider = Provider((ref) {
  final config = ref.watch(qdagNodeConfigProvider);
  return () => QdagClient.url(config.url, isSecure: config.isSecure);
});

final qdagClientProvider = Provider((ref) {
  final openClient = ref.watch(openNodeClientProvider);
  final inBackground = ref.watch(inBackgroundProvider);

  final client = inBackground ? VoidQdagClient() : openClient();

  ref.onDispose(() {
    client.close();
  });

  return client;
});

final balancesForAddressesProvider = FutureProvider.family
    .autoDispose<Iterable<BalancesByAddressEntry>, List<String>>(
        (ref, addresses) async {
  final client = ref.watch(qdagClientProvider);
  final balance = await client.getBalancesByAddresses(addresses);
  return balance;
});

final mainCardProvider =
    StateNotifierProvider<MainCardNotifier, MainCardState>((ref) {
  return MainCardNotifier();
});

final themeProvider = Provider((ref) {
  final themeSetting = ref.watch(themeSettingProvider);
  return themeSetting.getTheme();
});

final chainStateProvider = Provider((ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  return repository.getChainState();
});

final lastKnownVirtualDaaScoreProvider = StateProvider<BigInt>((ref) {
  final chainState = ref.watch(chainStateProvider);
  return chainState.virtualDaaScore;
});

/// The chain's DAA score, from the node. Also keeps the last known DAA score
/// and the blue score.
///
/// The node sends these once a second at most. QDAG adds about ten blocks a
/// second, so following each block would use a lot of mobile data.
final virtualDaaScoreProvider = StreamProvider((ref) {
  final client = ref.watch(qdagClientProvider);
  return client.notifyDagInfoChanged().map((info) {
    final virtualDaaScore = info.dagInfo.virtualDaaScore.toUnsignedBigInt();

    ref.read(lastKnownVirtualDaaScoreProvider.notifier).state =
        virtualDaaScore;
    ref.read(virtualSelectedParentBlueScoreProvider.notifier).state =
        info.virtualSelectedParentBlueScore.toUnsignedBigInt();

    return virtualDaaScore;
  });
});

final virtualSelectedParentBlueScoreProvider = StateProvider<BigInt>((ref) {
  final chainState = ref.watch(chainStateProvider);
  return chainState.virtualSelectedParentBlueScore;
});

final remoteRefreshProvider = StateProvider((ref) => 0);

final lockDisabledProvider = StateProvider((ref) => false);
final privacyOverlayDisabledProvider = StateProvider((ref) => false);

final maxSendProvider = Provider.autoDispose((ref) {
  final utxos = ref.watch(spendableUtxosProvider);
  final walletService = ref.watch(walletServiceProvider);
  final receiveAddress = ref.watch(receiveAddressProvider);
  // As many of the largest UTXOs as one standard transaction can spend. An
  // ML-DSA input weighs about four to eight P2PK inputs.
  final maxUtxos =
      walletService.utxosWithinMassLimit(utxos, receiveAddress.address);

  final maxWithFees =
      maxUtxos.fold<BigInt>(BigInt.zero, (total, element) {
    return total + element.utxoEntry.amount;
  });

  final maxSend =
      maxWithFees - walletService.baseFeeFor(maxUtxos, receiveAddress.address);
  if (maxSend < BigInt.zero) {
    return Amount.zero;
  }

  return Amount.raw(maxSend);
});

final appLinkProvider = StateProvider<String?>((ref) {
  return null;
});

final pendingTxsProvider = FutureProvider.autoDispose((ref) async {
  final client = ref.watch(qdagClientProvider);
  final addresses = ref.watch(activeAddressesProvider);
  // refresh when utxos change
  ref.watch(utxosChangedProvider);

  final pendingTxs = await client.getMempoolEntriesByAddresses(
    addresses,
    filterTransactionPool: false,
    includeOrphanPool: false,
  );

  return pendingTxs
      .expand(
        (entries) => entries.sending.map(
          (e) => ApiTransaction.fromRpc(e.transaction),
        ),
      )
      .toSet()
      .toList();
});

final rpcFeeEstimateProvider = FutureProvider.autoDispose((ref) async {
  // refresh once every 10 seconds
  ref.watch(timeProvider);
  final client = ref.watch(qdagClientProvider);

  try {
    final feeEstimate = await client.getFeeEstimate();
    return feeEstimate;
  } catch (e) {
    return null;
  }
});

extension BigIntExt on BigInt {
  BigInt min(BigInt min) => this < min ? min : this;
}

final feeEstimateProvider = Provider.family
    .autoDispose<List<(Amount, int?)>, (BigInt, Amount)>((ref, massAndFee) {
  final mass = massAndFee.$1;
  final baseFee = massAndFee.$2;

  final feeEstimate = ref.watch(rpcFeeEstimateProvider).valueOrNull;
  if (feeEstimate == null) {
    return [
      (Amount.value(Decimal.parse('0.001')), null),
      (Amount.value(Decimal.parse('0.01')), null),
      (Amount.value(Decimal.parse('0.1')), null),
    ];
  }

  Amount feeFor(double feeRate, BigInt mass, Amount baseFee) {
    final estimate = feeRate * mass.toDouble();
    return Amount.raw((BigInt.from(estimate) - baseFee.raw).min(BigInt.zero));
  }

  final fees = [
    if (feeEstimate.lowBuckets.isNotEmpty)
      (
        feeFor(feeEstimate.lowBuckets.first.feerate, mass, baseFee),
        feeEstimate.lowBuckets.first.estimatedSeconds.toInt(),
      ),
    if (feeEstimate.normalBuckets.isNotEmpty)
      (
        feeFor(feeEstimate.normalBuckets.first.feerate, mass, baseFee),
        feeEstimate.normalBuckets.first.estimatedSeconds.toInt(),
      ),
    (
      feeFor(feeEstimate.priorityBucket.feerate, mass, baseFee),
      feeEstimate.priorityBucket.estimatedSeconds.toInt(),
    ),
  ].where((fee) => fee.$1.raw > BigInt.zero).toList();
  return fees;
});

final kasSymbolProvider = Provider((ref) {
  final network = ref.watch(networkProvider);

  return switch (network) {
    QdagNetwork.mainnet => 'QDAG',
    _ => 'TQDAG',
  };
});

final symbolProvider = Provider.family<String, Amount>((ref, amount) {
  final kasSymbol = ref.watch(kasSymbolProvider);
  if (amount.tokenInfo.tokenId != TokenInfo.qdag.tokenId) {
    return amount.symbolLabel;
  }

  return kasSymbol;
});
