import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/qdag/pq/mldsa.dart';
import 'package:quantumdag_mobile/qdag/pq/mldsa_derivation.dart';
import 'package:quantumdag_mobile/qdag/transaction/txscript.dart';
import 'package:pointycastle/digests/sha256.dart';

import 'support/qdag_vectors.dart';

/// One key from test/fixtures/mldsa<level>_abandon_art.txt, which CIRCL
/// generated (tools/qdag_harness mldsa-keys <level>). The TREZOR entries stand in for the
/// stored seed of a wallet restored with a BIP39 passphrase.
class _Vector {
  final MlDsaLevel level;
  final String passphrase;
  final Uint8List seed;
  final String domain;
  final String path;
  final Map<String, String> fields = {};
  final Map<String, String> addresses = {};

  _Vector(this.level, this.passphrase, this.seed, this.domain, this.path);
}

List<_Vector> _parseVectors(MlDsaLevel level) {
  final vectors = <_Vector>[];
  late String passphrase;
  late Uint8List seed;
  for (final raw in File(
    'test/fixtures/mldsa${level.number}_abandon_art.txt',
  ).readAsLinesSync()) {
    final line = raw.trim();
    final section = RegExp(r'BIP39 passphrase "(.*)"').firstMatch(line);
    if (section != null) passphrase = section[1]!;
    if (line.startsWith('bip39 seed: ')) seed = hexToBytes(line.substring(12));
    final header = RegExp(r'^\[(\w+)\] (m/\d+/\d+)$').firstMatch(line);
    if (header != null) {
      vectors.add(_Vector(level, passphrase, seed, header[1]!, header[2]!));
      continue;
    }
    final field = RegExp(
      r'^(kseed|pk_sha256|pkhash|redeem)=([0-9a-f]+)',
    ).firstMatch(line);
    if (field != null) vectors.last.fields[field[1]!] = field[2]!;
    final address = RegExp(
      r'^(quantumdag\w*) (P2PKH-MLDSA\d+|P2SH\(P2PKH-MLDSA\d+\)): (\S+)$',
    ).firstMatch(line);
    if (address != null) {
      vectors.last.addresses['${address[1]} ${address[2]}'] = address[3]!;
    }
  }
  return vectors;
}

MlDsaLevel _level(Map<String, dynamic> v) =>
    MlDsaLevel.values.firstWhere((level) => level.number == v['level']);

void main() {
  const mnemonic =
      'abandon abandon abandon abandon abandon abandon abandon '
      'abandon abandon abandon abandon abandon abandon abandon abandon abandon '
      'abandon abandon abandon abandon abandon abandon abandon art';
  final vectors = [
    for (final level in MlDsaLevel.values) ..._parseVectors(level),
  ];

  test('the vector files have every key', () {
    for (final level in MlDsaLevel.values) {
      final ofLevel = vectors.where((v) => v.level == level);
      expect(ofLevel, hasLength(16));
      for (final multisig in [false, true]) {
        final domain = mldsaKeySeedDomain(level, multisig: multisig);
        expect(ofLevel.where((v) => v.domain == domain), hasLength(8));
      }
    }
  });

  test('the levels have the FIPS 204 sizes', () {
    expect(
      [
        for (final level in MlDsaLevel.values)
          (level.number, level.publicKeySize, level.signatureSize),
      ],
      [(44, 1312, 2420), (65, 1952, 3309), (87, 2592, 4627)],
    );
  });

  test('the stored seed is the BIP39 seed, with and without a passphrase', () {
    expect(mnemonicToSeedHex(mnemonic), vectors.first.seed.hex);
    expect(
      mnemonicToSeedHex(mnemonic, passphrase: 'TREZOR'),
      vectors.last.seed.hex,
    );
  });

  group('derivation matches CIRCL', () {
    for (final v in vectors) {
      final passphrase = v.passphrase.isEmpty ? 'no passphrase' : v.passphrase;
      test('${v.domain} ${v.path} ($passphrase)', () {
        final kseed = mldsaKeySeed(
          v.level,
          v.seed,
          v.path,
          multisig: v.domain == mldsaKeySeedDomain(v.level, multisig: true),
        );
        expect(kseed.hex, v.fields['kseed']);

        final keyPair = MlDsaSigner.keyPairFromSeed(v.level, kseed);
        expect(keyPair.publicKey, hasLength(v.level.publicKeySize));
        expect(keyPair.secretKey, hasLength(v.level.secretKeySize));
        expect(
          SHA256Digest().process(keyPair.publicKey).hex,
          v.fields['pk_sha256'],
        );
        final pkHash = blake2b256(keyPair.publicKey);
        expect(pkHash.hex, v.fields['pkhash']);

        if (v.domain != mldsaKeySeedDomain(v.level)) return;
        final parts = v.path.split('/');
        expect(
          mldsaPublicKeyHash(
            v.level,
            v.seed,
            typeIndex: int.parse(parts[1]),
            index: int.parse(parts[2]),
          ).hex,
          v.fields['pkhash'],
        );
        final redeem = singleSigRedeemScript(
          keyPair.publicKey,
          SignatureScheme.mldsa(v.level),
        );
        final number = v.level.number;
        expect(redeem.hex, v.fields['redeem']);
        for (final (name, prefix) in [
          ('quantumdag', AddressPrefix.qdag),
          ('quantumdagtest', AddressPrefix.qdagTest),
        ]) {
          expect(
            Address.pubKeyHashMLDSA(
              prefix: prefix,
              level: v.level,
              hash: pkHash,
            ).encoded,
            v.addresses['$name P2PKH-MLDSA$number'],
          );
          expect(
            Address.scriptHash(
              prefix: prefix,
              hash: blake2b256(redeem),
            ).encoded,
            v.addresses['$name P2SH(P2PKH-MLDSA$number)'],
          );
        }
      });
    }
  });

  group('QDAG libqdagwallet vectors', () {
    final seed = hexToBytes(qdagVectors['bip39Seed']);
    for (final v in qdagList('mldsaKeys')) {
      final level = _level(v);
      test('${level.label} ${v['path']} full public key and addresses', () {
        final parts = (v['path'] as String).split('/');
        final keyPair = mldsaKeyPair(
          level,
          seed,
          typeIndex: int.parse(parts[1]),
          index: int.parse(parts[2]),
        );
        expect(keyPair.publicKey.hex, v['publicKey']);
        final hash = blake2b256(keyPair.publicKey);
        expect(hash.hex, v['pkHash']);
        final redeem = payToPubKeyHashScript(hash, mldsaCheckSigOp(level));
        expect(redeem.hex, v['redeemScript']);
        final addresses = (v['addresses'] as Map).cast<String, String>();
        for (final (name, prefix) in [
          ('quantumdag', AddressPrefix.qdag),
          ('quantumdagtest', AddressPrefix.qdagTest),
        ]) {
          expect(
            Address.pubKeyHashMLDSA(
              prefix: prefix,
              level: level,
              hash: hash,
            ).encoded,
            addresses['mldsa${level.number}P2pkh/$name'],
          );
          expect(
            Address.scriptHash(
              prefix: prefix,
              hash: blake2b256(redeem),
            ).encoded,
            addresses['mldsa${level.number}P2sh/$name'],
          );
        }
      });
    }
  });

  group('signatures', () {
    final seed = hexToBytes(qdagVectors['bip39Seed']);

    for (final v in qdagList('mldsaDeterministicSignatures')) {
      final level = _level(v);
      test(
        'deterministic ${level.label} signature for ${v['path']} equals CIRCL '
        'byte for byte',
        () {
          final parts = (v['path'] as String).split('/');
          final keyPair = mldsaKeyPair(
            level,
            seed,
            typeIndex: int.parse(parts[1]),
            index: int.parse(parts[2]),
          );
          final message = hexToBytes(v['message']);
          final signature = keyPair.signDeterministic(message);
          expect(signature, hasLength(level.signatureSize));
          expect(signature.hex, v['signature']);
          expect(
            MlDsaSigner.verify(
              level,
              keyPair.publicKey,
              message,
              hexToBytes(v['signature']),
            ),
            isTrue,
          );
        },
      );
    }

    for (final level in MlDsaLevel.values) {
      test(
        'hedged ${level.label} signatures verify, differ, reject tampering',
        () {
          final keyPair = mldsaKeyPair(level, seed, typeIndex: 0, index: 0);
          final message = blake2b256(stringToBytesUtf8('message'));
          final a = keyPair.sign(message);
          final b = keyPair.sign(message);
          expect(a, isNot(equals(b)));
          expect(keyPair.verify(message, a), isTrue);
          expect(keyPair.verify(message, b), isTrue);

          final tampered = Uint8List.fromList(a)..[100] ^= 1;
          expect(keyPair.verify(message, tampered), isFalse);
          final otherMessage = Uint8List.fromList(message)..[0] ^= 1;
          expect(keyPair.verify(otherMessage, a), isFalse);
          final other = mldsaKeyPair(level, seed, typeIndex: 0, index: 1);
          expect(other.verify(message, a), isFalse);
        },
      );
    }
  });
}
