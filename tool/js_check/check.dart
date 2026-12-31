import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:quantumdag_mobile/encrypt/crypter.dart';
import 'package:quantumdag_mobile/qdag/pq/mldsa_derivation.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/qdag/transaction/mass_calculator.dart';
import 'package:quantumdag_mobile/qdag/transaction/txscript.dart';

import '../../test/support/seed_signer.dart';
import '../../test/support/tx_json.dart';

/// Compares the wallet, compiled to JavaScript, with QuantumDAG's vectors.
/// Browsers do bitwise operations on 32 bits only, and lose whole numbers over
/// 2^53, so code that is right on a phone can be wrong there.
/// Run it with tool/js_check/run.sh.

@JS('vectors')
external JSString get _vectors;

@JS('report')
external void _report(JSString failures, JSNumber checks);

var _checks = 0;
final _failures = <String>[];

void _expect(String name, Object? Function() actual, Object? expected) {
  _checks++;
  Object? result;
  try {
    result = actual();
  } catch (e) {
    result = 'error: $e';
  }
  if (result != expected) _failures.add('$name: $result instead of $expected');
}

MlDsaLevel _level(Map<String, dynamic> v) =>
    MlDsaLevel.values.firstWhere((level) => level.number == v['level']);

Future<void> main() async {
  final all = jsonDecode(_vectors.toDart) as Map<String, dynamic>;
  List<Map<String, dynamic>> list(String key) =>
      (all[key] as List).cast<Map<String, dynamic>>();

  _expect('seed', () => mnemonicToSeedHex(all['mnemonic']), all['bip39Seed']);
  _expect('mnemonic', () => isValidMnemonic(generateMnemonic()), true);

  for (final v in list('addresses')) {
    final prefix = AddressPrefix.values.firstWhere(
      (p) => '$p' == v['prefix'] || v['address'].startsWith('${p.name}:'),
      orElse: () => AddressPrefix.unknown,
    );
    final address = Address.tryParse(v['address'], expectedPrefix: prefix);
    _expect('payload', () => address?.scriptAddress().hex, v['payload']);
    _expect('address', () => address?.encoded, v['address']);
    _expect(
      'script',
      () => payToAddressScript(address!).scriptPublicKey.hex,
      v['scriptPublicKey'],
    );
    final wrong = v['address'].replaceRange(20, 21, 'q') as String;
    if (wrong != v['address']) {
      _expect(
        'mistyped address',
        () => Address.tryParse(wrong, expectedPrefix: prefix),
        null,
      );
    }
    // As early web builds saved it.
    final end = v['address'].length - 8;
    _expect(
      'saved with a wrong checksum',
      () => Address.fromJson('${v['address'].substring(0, end)}qqqqqqqq')
          .encoded,
      v['address'],
    );
  }

  final seed = hexToBytes(all['bip39Seed']);
  for (final v in list('walletKeys')) {
    final type = v['ecdsa'] ? HdWalletType.ecdsa : HdWalletType.schnorr;
    _expect(
      'wallet key',
      () => HdWallet.forSeed(
        seed,
        type: type,
      ).derivePublicKey(typeIndex: v['keychain'], index: v['index']).hex,
      v['publicKey'],
    );
  }

  for (final v in list('mldsaKeys')) {
    final path = (v['path'] as String).split('/');
    _expect(
      'ML-DSA-${v['level']} key',
      () => mldsaKeyPair(
        _level(v),
        seed,
        typeIndex: int.parse(path[1]),
        index: int.parse(path[2]),
      ).publicKey.hex,
      v['publicKey'],
    );
  }
  for (final v in list('mldsaDeterministicSignatures')) {
    final path = (v['path'] as String).split('/');
    final message = hexToBytes(v['message']);
    final pair = mldsaKeyPair(
      _level(v),
      seed,
      typeIndex: int.parse(path[1]),
      index: int.parse(path[2]),
    );
    _expect(
      'ML-DSA-${v['level']} signature',
      () => pair.signDeterministic(message).hex,
      v['signature'],
    );
    _expect(
      'ML-DSA-${v['level']} hedged signature',
      () => pair.verify(message, pair.sign(message)),
      true,
    );
  }

  final unsigned = txFromHarnessJson(all['unsignedTx']);
  final signed = txFromHarnessJson(all['signedTx']);
  _expect('transaction id', () => transactionId(signed), all['signedTxId']);
  _expect(
    'mass',
    () => MassCalculator.defaultCalculator.calcTxComputeMass(tx: signed),
    all['signedTxMass'],
  );
  for (final (i, v) in list('sighashes').indexed) {
    _expect(
      'Schnorr sighash',
      () => calculateSignatureHashSchnorr(
        tx: unsigned,
        inputIndex: i,
        hashType: SigHashType.sigHashAll,
        sighashReusedValues: SighashReusedValues(),
      ).hex,
      v['schnorr'],
    );
    _expect(
      'ECDSA sighash',
      () => calculateSignatureHashECDSA(
        tx: unsigned,
        inputIndex: i,
        hashType: SigHashType.sigHashAll,
        sighashReusedValues: SighashReusedValues(),
      ).hex,
      v['ecdsa'],
    );
    for (final level in MlDsaLevel.values) {
      _expect(
        '${level.label} sighash',
        () => calculateSignatureHashMLDSA(
          level: level,
          tx: unsigned,
          inputIndex: i,
          hashType: SigHashType.sigHashAll,
          sighashReusedValues: SighashReusedValues(),
        ).hex,
        v['mldsa${level.number}'],
      );
    }
  }

  // Signatures with random parts: the wallet's own signer must accept its key.
  for (final type in HdWalletType.values) {
    final signer = SeedSigner(seed, type);
    for (final form in AddressForm.values) {
      // Those take several signers, and legacy wallets have no ML-DSA keys.
      if (form.name.toLowerCase().endsWith('multisig')) continue;
      if (type == HdWalletType.legacy && form.mldsaLevel != null) continue;
      _checks++;
      try {
        final address = signer.address(0, 0, form);
        final signatures = await signer.signInputs(
          schnorrSighashes: [hexToBytes(list('sighashes')[0]['schnorr'])],
          address: address,
        );
        if (signatures.length != 1) _failures.add('$type $form: no signature');
      } catch (e) {
        _failures.add('$type $form: $e');
      }
    }
  }

  // The recovery phrase is stored like this.
  _expect('stored seed', () {
    final locked = NanoCrypt.encrypt(seed, 'päss');
    return NanoCrypt.decrypt(locked, 'päss').hex;
  }, seed.hex);
  _expect('BLAKE3 of 3 chunks', () => blake3digest(Uint8List(3000)).hex,
      '93d53f96837a684944812bb1e52d65356b92a97973b785341592c0344f2e8969');

  _report(_failures.join('\n').toJS, _checks.toJS);
}
