import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:logger/logger.dart';
import 'package:quantumdag_mobile/database/boxes.dart';
import 'package:quantumdag_mobile/database/database.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/transactions/transaction_notifier.dart';
import 'package:quantumdag_mobile/transactions/transaction_types.dart';
import 'package:quantumdag_mobile/transactions/tx_cache_service.dart';

/// A testnet transaction as explorer.hoosat.fi serves it (two of its inputs).
final _json = jsonDecode(
        File('test/fixtures/explorer_transaction.json').readAsStringSync())
    as Map<String, dynamic>;

class _FakeExplorer extends QdagApiExplorer {
  _FakeExplorer() : super('');

  @override
  Future<List<ApiTransaction>> getTransactions({
    required Iterable<String> ids,
    ResolvePreviousOutpoints resolvePreviousOutpoints =
        ResolvePreviousOutpoints.light,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) async =>
      [ApiTransaction.fromJson(_json)];
}

void main() {
  test('reads an explorer transaction, and stores and reads it back', () {
    final tx = ApiTransaction.fromJson(_json);
    expect(tx.outputs.first.amount, 10000000000);
    expect(tx.inputs.map((i) => i.sigOpCount), [BigInt.one, BigInt.one]);
    expect(tx.inputs.first.previousOutpointAmount, 1000699685);
    expect(ApiTransaction.fromJson(jsonDecode(jsonEncode(tx.toJson()))), tx);
  });

  test('an output without an address does not lose the transaction', () {
    final json = jsonDecode(jsonEncode(_json)) as Map<String, dynamic>;
    json['outputs'][1]
      ..['script_public_key_address'] = null
      ..['script_public_key_type'] = null;
    final tx = ApiTransaction.fromJson(json);
    expect(tx.outputs[1].scriptPublicKeyAddress, '');
  });

  test('the transaction of a new coin shows in an empty history', () async {
    final dir = await Directory.systemTemp.createTemp('history_test');
    Hive.init(dir.path);
    Hive.registerAdapter(txAdapter);
    Hive.registerAdapter(txIndexAdapter);
    final cache = TxCacheService(
      txIndexBox: IndexedTypedBox(await Hive.openBox<TxIndex>('index')),
      txBox: LazyTypedBox(await Hive.openLazyBox<Tx>('txs')),
      log: Logger(level: Level.off),
    )..api = QdagApiService(_FakeExplorer());
    final notifier = TransactionNotifier(cache: cache);

    final id = _json['transaction_id'] as String;
    await notifier.checkForMissingTxs([id]);
    expect(notifier.loadedTxs.map((tx) => tx.id), [id]);

    await Hive.close();
    await dir.delete(recursive: true);
  });
}
