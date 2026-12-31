import 'dart:async';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/grpc/rpc.pb.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/utxos/utxos_providers.dart';

RpcTransactionEntry _tx(String id, {String? spends, bool mempool = false}) =>
    RpcTransactionEntry(
      isInMempool: mempool,
      acceptingBlockHash: 'accepting',
      acceptingBlockBlueScore: Int64(50),
      transaction: RpcTransaction(
        inputs: [
          if (spends != null)
            RpcTransactionInput(
              previousOutpoint: RpcOutpoint(transactionId: spends, index: 0),
            ),
        ],
        verboseData: RpcTransactionVerboseData(transactionId: id),
      ),
    );

UtxosByAddressesEntry _coin(String txId, {String address = 'mine'}) =>
    UtxosByAddressesEntry(
      address: address,
      outpoint: RpcOutpoint(transactionId: txId, index: 0),
    );

class _Client extends VoidQdagClient {
  final List<RpcTransactionEntry> txs;
  final requests = <String>[];

  /// How many requests go by before the chain has the transactions.
  int early = 0;

  _Client(this.txs);

  @override
  Future<GetTransactionsResponseMessage> getTransactions({
    Iterable<String> transactionIds = const [],
    Iterable<String> addresses = const [],
    String startHash = '',
    int limit = 0,
  }) async {
    requests.add([...transactionIds, ...addresses].join(','));
    if (early > 0) {
      early--;
      return GetTransactionsResponseMessage();
    }
    return GetTransactionsResponseMessage(
      entries: txs.where(
        (tx) =>
            addresses.isNotEmpty ||
            transactionIds.contains(tx.transaction.verboseData.transactionId),
      ),
    );
  }
}

void main() {
  Future<List<String>> behind(
    _Client client, {
    List<UtxosByAddressesEntry> added = const [],
    List<UtxosByAddressesEntry> removed = const [],
  }) async =>
      [
        await for (final txs in NodeHistory(client).behindCoinChanges(
          UtxosChangedNotificationMessage(added: added, removed: removed),
          delays: [Duration.zero, Duration.zero, Duration.zero],
        ))
          for (final tx in txs) tx.transactionId,
      ];

  test('a received coin is looked up by its transaction only', () async {
    final client = _Client([_tx('paid'), _tx('other')]);
    expect(await behind(client, added: [_coin('paid')]), ['paid']);
    expect(client.requests, ['paid']);
  });

  test('a payment with change needs no search by address', () async {
    final client = _Client([_tx('sent', spends: 'old')]);
    expect(
      await behind(client, added: [_coin('sent')], removed: [_coin('old')]),
      ['sent'],
    );
    expect(client.requests, ['sent']);
  });

  test('a payment without change is found by the address it spent from',
      () async {
    final client = _Client([
      _tx('sent', spends: 'old'),
      _tx('waiting', mempool: true),
    ]);
    expect(await behind(client, removed: [_coin('old')]), ['sent']);
    expect(client.requests, ['mine']);
  });

  test('a transaction the chain does not have yet is looked up again',
      () async {
    final client = _Client([_tx('paid')])..early = 1;
    expect(await behind(client, added: [_coin('paid')]), ['paid']);
    expect(client.requests, ['paid', 'paid']);
  });

  test('coins that keep arriving are not held back', () async {
    final source = StreamController<UtxosChangedNotificationMessage>();
    final batches = <int>[];
    final subscription = batchUtxoChanges(
      source.stream,
      interval: const Duration(milliseconds: 100),
    ).listen((batch) => batches.add(batch.added.length));

    for (var i = 0; i < 30; i++) {
      source.add(UtxosChangedNotificationMessage(added: [_coin('tx$i')]));
      await Future.delayed(const Duration(milliseconds: 20));
    }
    expect(batches.length, greaterThan(1));
    await source.close();
    await Future.delayed(const Duration(milliseconds: 20));
    expect(batches.reduce((a, b) => a + b), 30);
    await subscription.cancel();
  });
}
