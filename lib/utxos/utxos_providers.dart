import 'dart:async';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/core_providers.dart';
import '../database/boxes.dart';
import '../qdag/grpc/rpc.pb.dart';
import '../qdag/transaction/types.dart';
import '../wallet_address/wallet_address_providers.dart';
import '../wallet_auth/wallet_auth_providers.dart';
import '../wallet_balance/wallet_balance_providers.dart';
import 'utxos_notifier.dart';

final _utxoBoxProvider = Provider.autoDispose<TypedBox<Utxo>>((ref) {
  final boxInfo = ref.watch(walletBoxInfoProvider);
  final db = ref.watch(dbProvider);

  final boxKey = boxInfo.utxo.boxKey;
  final box = db.getTypedBox<Utxo>(boxKey);

  return box;
});

final utxosChangedProvider = StreamProvider.autoDispose((ref) {
  final client = ref.watch(qdagClientProvider);
  final addresses = ref.watch(allAddressesProvider);

  return batchUtxoChanges(client.notifyUtxosChanged(addresses));
});

/// Collects the changes of [interval] into one. A wallet that is paid all the
/// time, such as a miner's, still gets a change every [interval].
Stream<UtxosChangedNotificationMessage> batchUtxoChanges(
  Stream<UtxosChangedNotificationMessage> source, {
  Duration interval = const Duration(milliseconds: 500),
}) {
  late StreamController<UtxosChangedNotificationMessage> controller;
  StreamSubscription<UtxosChangedNotificationMessage>? subscription;
  Timer? timer;
  final pending = <UtxosChangedNotificationMessage>[];

  controller = StreamController<UtxosChangedNotificationMessage>(
    onListen: () {
      subscription = source.listen(
        (event) {
          pending.add(event);
          timer ??= Timer(interval, () {
            timer = null;
            if (pending.isEmpty) {
              return;
            }
            controller.add(_mergeUtxoChanges(pending));
            pending.clear();
          });
        },
        onError: controller.addError,
        onDone: () {
          timer?.cancel();
          if (pending.isNotEmpty) {
            controller.add(_mergeUtxoChanges(pending));
            pending.clear();
          }
          controller.close();
        },
      );
    },
    onCancel: () async {
      timer?.cancel();
      await subscription?.cancel();
    },
  );

  return controller.stream;
}

UtxosChangedNotificationMessage _mergeUtxoChanges(
  List<UtxosChangedNotificationMessage> changes,
) {
  String keyFor(UtxosByAddressesEntry entry) {
    final outpoint = entry.outpoint;
    return '${entry.address}:${outpoint.transactionId}:${outpoint.index}';
  }

  final added = <String, UtxosByAddressesEntry>{};
  final removed = <String, UtxosByAddressesEntry>{};
  for (final change in changes) {
    for (final entry in change.removed) {
      final key = keyFor(entry);
      added.remove(key);
      removed[key] = entry;
    }
    for (final entry in change.added) {
      final key = keyFor(entry);
      removed.remove(key);
      added[key] = entry;
    }
  }

  return UtxosChangedNotificationMessage(
    added: added.values,
    removed: removed.values,
  );
}

final utxoNotifierProvider = ChangeNotifierProvider.autoDispose<UtxosNotifier>((
  ref,
) {
  final client = ref.watch(qdagClientProvider);
  final utxoBox = ref.watch(_utxoBoxProvider);
  final log = ref.watch(loggerProvider);

  final notifier = UtxosNotifier(client: client, utxoBox: utxoBox, log: log);

  ref.listen(balanceNotifierProvider.select((notifier) => notifier.balances), (
    _,
    balances,
  ) {
    log.d('UTXOs - Refresh with balances for ${balances.keys}');
    notifier.refreshWithBalances(balances: balances);
  }, fireImmediately: true);

  ref.listen(utxosChangedProvider, (_, next) {
    if (next.asData?.value case final message?) {
      log.d(
        'UTXOs - ${message.added.length} added, '
        '${message.removed.length} removed',
      );
      notifier.applyChanges(message);
    }
  });

  ref.onDispose(() {
    notifier.disposed = true;
  });

  return notifier;
});

final utxoListProvider = Provider.autoDispose((ref) {
  return ref.watch(
    utxoNotifierProvider.select((notifier) => notifier.utxoList),
  );
});

// QDAG nodes accept and relay a transaction only once every input is this
// many DAA score units old (mempool InputMinAgeDAAScore, default 1000), and a
// coinbase input only after consensus coinbase maturity (200) as well.
final kInputMinAgeDaaScore = BigInt.from(1000);
final kCoinbaseMaturityDaaScore = BigInt.from(200);

/// Whether nodes will accept a transaction spending [utxo] at
/// [virtualDaaScore] (QDAG mempool inputBelowMinAge). Younger coins are
/// rejected as immature spends, so they are not offered for spending.
bool isUtxoOldEnough(Utxo utxo, BigInt virtualDaaScore) {
  // Until the chain's DAA score is known, don't hide ordinary coins; the node
  // still refuses a spend that is too young.
  if (virtualDaaScore == BigInt.zero) {
    return !utxo.utxoEntry.isCoinbase;
  }
  var required = utxo.utxoEntry.blockDaaScore + kInputMinAgeDaaScore;
  if (utxo.utxoEntry.isCoinbase) {
    required += kCoinbaseMaturityDaaScore;
  }
  return virtualDaaScore >= required;
}

final spendableUtxosProvider = Provider.autoDispose((ref) {
  final utxos = ref.watch(utxoListProvider);
  // Re-evaluate as coins come of age, in steps of 100 DAA score units rather
  // than on every DAA score notification.
  ref.watch(
    lastKnownVirtualDaaScoreProvider.select(
      (score) => score ~/ BigInt.from(100),
    ),
  );
  final virtualDaaScore = ref.read(lastKnownVirtualDaaScoreProvider);

  final spendableUtxos = utxos.where((utxo) {
    return isUtxoOldEnough(utxo, virtualDaaScore);
  }).toList();

  spendableUtxos.sort(
    (a, b) => b.utxoEntry.amount.compareTo(a.utxoEntry.amount),
  );

  return spendableUtxos;
});

/// The spendable coins that no transaction the wallet just submitted uses.
/// Merging takes these; replacing a pending transaction needs its own coins,
/// so it takes [spendableUtxosProvider].
List<Utxo> unusedSpendableUtxos(WidgetRef ref) {
  final notifier = ref.read(utxoNotifierProvider);
  return ref
      .read(spendableUtxosProvider)
      .where((utxo) => !notifier.isHeldBack(utxo))
      .toList();
}

final selectedUtxosProvider = StateProvider<ISet<Utxo>>((ref) => ISet());
