import 'dart:async';
import 'dart:io';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:quantumdag_mobile/database/boxes.dart';
import 'package:quantumdag_mobile/database/database.dart';
import 'package:quantumdag_mobile/qdag/grpc/rpc.pb.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/utxos/utxos_notifier.dart';
import 'package:logger/logger.dart';

const _address =
    'quantumdag:qz20g2ugrrm629fnnvmfjpsjlx9zu2f2zj828wwpv9gvxcnajl0qsn7zff2k8';

UtxosByAddressesEntry _entry(String txId, int amount, {int daaScore = 1}) =>
    UtxosByAddressesEntry(
      address: _address,
      outpoint: RpcOutpoint(transactionId: txId, index: 0),
      utxoEntry: RpcUtxoEntry(
        amount: Int64(amount),
        scriptPublicKey: RpcScriptPublicKey(scriptPublicKey: '00'),
        blockDaaScore: Int64(daaScore),
      ),
    );

/// A node whose coins the test sets, and which can hold a fetch back.
class _FakeClient extends VoidQdagClient {
  List<UtxosByAddressesEntry> utxos = [];
  Completer<void>? gate;
  int fetches = 0;
  int failures = 0;

  @override
  Future<List<UtxosByAddressesEntry>> getUtxosByAddresses(
    Iterable<String> addresses,
  ) async {
    fetches++;
    if (failures > 0) {
      failures--;
      throw Exception('unreachable');
    }
    final snapshot = List.of(utxos);
    await gate?.future;
    return snapshot;
  }
}

void main() {
  late Directory dir;
  late Box<Utxo> box;
  late _FakeClient client;

  setUpAll(() => Hive.registerAdapter(utxoAdapter));

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('utxos_test');
    Hive.init(dir.path);
    box = await Hive.openBox<Utxo>('utxos');
    client = _FakeClient();
  });

  tearDown(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  UtxosNotifier notifier() => UtxosNotifier(
        utxoBox: TypedBox(box),
        client: client,
        log: Logger(level: Level.off),
      );

  Set<String> ids(Iterable<Utxo> utxos) =>
      utxos.map((u) => u.outpoint.transactionId).toSet();

  test('applies notified coins without fetching', () async {
    final n = notifier();
    await n.applyChanges(UtxosChangedNotificationMessage(
      added: [_entry('aa', 5), _entry('bb', 7)],
    ));
    await n.applyChanges(UtxosChangedNotificationMessage(
      removed: [_entry('aa', 5)],
      added: [_entry('cc', 1)],
    ));

    expect(client.fetches, 0);
    expect(ids(n.utxoList), {'bb', 'cc'});
    expect(ids(box.values), {'bb', 'cc'});
    expect(n.utxoFor('bb', 0)?.utxoEntry.amount, BigInt.from(7));
    // The history still knows the spent coin for the transaction that
    // spent it; it is no longer spendable.
    expect(n.isWalletOutpoint(Outpoint(transactionId: 'aa', index: 0)), true);
    expect(n.utxoFor('aa', 0)?.utxoEntry.amount, BigInt.from(5));

    // A reopened wallet starts from the box.
    expect(ids(notifier().utxoList), {'bb', 'cc'});
  });

  test('a refresh writes only the coins that changed', () async {
    final n = notifier();
    await n.applyChanges(UtxosChangedNotificationMessage(
      added: [_entry('aa', 5), _entry('bb', 7)],
    ));
    final keptCoin = box.get('bb:0');

    client.utxos = [_entry('bb', 7), _entry('cc', 3)];
    await n.refresh(addresses: [_address]);

    expect(ids(n.utxoList), {'bb', 'cc'});
    expect(ids(box.values), {'bb', 'cc'});
    expect(identical(box.get('bb:0'), keptCoin), true);
  });

  test('refreshes at most once a minute unless forced', () async {
    final n = notifier();
    await n.refresh(addresses: [_address]);
    await n.refresh(addresses: [_address]);
    expect(client.fetches, 1);
    await n.refresh(addresses: [_address], force: true);
    expect(client.fetches, 2);
  });

  test('a refresh does not undo a coin notified while it fetched', () async {
    final n = notifier();
    client.utxos = [_entry('aa', 5)];
    client.gate = Completer();
    final refresh = n.refresh(addresses: [_address]);

    // The node spends aa and adds bb after the fetch took its snapshot.
    await n.applyChanges(UtxosChangedNotificationMessage(
      removed: [_entry('aa', 5)],
      added: [_entry('bb', 2)],
    ));
    client.gate!.complete();
    await refresh;

    expect(ids(n.utxoList), {'bb'});
  });

  UtxosNotifier quickNotifier(Duration interval) => UtxosNotifier(
        utxoBox: TypedBox(box),
        client: client,
        log: Logger(level: Level.off),
        balanceCheckDelay: const Duration(milliseconds: 10),
        refreshInterval: interval,
      );

  test('a mismatch fetch that fails is tried again', () async {
    client
      ..failures = 2
      ..utxos = [_entry('aa', 5)];
    final n = quickNotifier(const Duration(milliseconds: 50));
    n.refreshWithBalances(balances: {_address: BigInt.from(5)}.lock);
    await Future.delayed(const Duration(milliseconds: 400));
    expect(client.fetches, 3);
    expect(ids(n.utxoList), {'aa'});
    expect(n.lastRefreshFailed, false);
  });

  test('a mismatch right after a fetch is fetched later, not dropped',
      () async {
    final n = quickNotifier(const Duration(milliseconds: 200));
    await n.refresh(addresses: [_address]);
    client.utxos = [_entry('aa', 5)];
    n.refreshWithBalances(balances: {_address: BigInt.from(5)}.lock);
    await Future.delayed(const Duration(milliseconds: 60));
    expect(client.fetches, 1);
    await Future.delayed(const Duration(milliseconds: 400));
    expect(client.fetches, 2);
    expect(ids(n.utxoList), {'aa'});
  });

  test('coins of a submitted transaction are held back', () async {
    final n = notifier();
    await n.applyChanges(UtxosChangedNotificationMessage(
      added: [_entry('aa', 5), _entry('bb', 7)],
    ));
    n.holdBack([Outpoint(transactionId: 'aa', index: 0)]);
    expect(ids(n.utxoList.where((u) => !n.isHeldBack(u))), {'bb'});
    // Still listed: replacing the transaction needs it.
    expect(ids(n.utxoList), {'aa', 'bb'});
  });

  test('only a lasting balance mismatch triggers a fetch', () async {
    const delay = Duration(milliseconds: 50);
    final n = UtxosNotifier(
      utxoBox: TypedBox(box),
      client: client,
      log: Logger(level: Level.off),
      balanceCheckDelay: delay,
    );
    n.refreshWithBalances(balances: {_address: BigInt.from(5)}.lock);
    // The notification arrives before the check.
    await n.applyChanges(UtxosChangedNotificationMessage(
      added: [_entry('aa', 5)],
    ));
    await Future.delayed(delay * 2);
    expect(client.fetches, 0);

    n.refreshWithBalances(balances: {_address: BigInt.from(9)}.lock);
    await Future.delayed(delay * 2);
    expect(client.fetches, 1);
  });
}
