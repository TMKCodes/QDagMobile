import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/utxos/utxos_providers.dart';

Utxo _utxo(int blockDaaScore, {bool coinbase = false}) => Utxo(
      address: 'quantumdagtest:',
      outpoint: Outpoint(transactionId: '00' * 32, index: 0),
      utxoEntry: UtxoEntry(
        amount: BigInt.from(100000000),
        scriptPublicKey: ScriptPublicKey(scriptPublicKey: Uint8List(0), version: 0),
        blockDaaScore: BigInt.from(blockDaaScore),
        isCoinbase: coinbase,
      ),
    );

void main() {
  test('a coin is spendable once it is 1000 DAA score units old (QDAG mempool)', () {
    // The coin QDAG refused on testnet: created at 755170, relayed from 756170.
    final utxo = _utxo(755170);
    expect(isUtxoOldEnough(utxo, BigInt.from(755872)), isFalse);
    expect(isUtxoOldEnough(utxo, BigInt.from(756169)), isFalse);
    expect(isUtxoOldEnough(utxo, BigInt.from(756170)), isTrue);
  });

  test('a coinbase coin also needs coinbase maturity', () {
    final utxo = _utxo(1000, coinbase: true);
    expect(isUtxoOldEnough(utxo, BigInt.from(2199)), isFalse);
    expect(isUtxoOldEnough(utxo, BigInt.from(2200)), isTrue);
  });

  test('before the DAA score is known, ordinary coins stay spendable', () {
    expect(isUtxoOldEnough(_utxo(755170), BigInt.zero), isTrue);
    expect(isUtxoOldEnough(_utxo(1, coinbase: true), BigInt.zero), isFalse);
  });
}
