import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/bech32/bech32.dart' as bech32;
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/qdag/transaction/txscript.dart';

import 'support/qdag_vectors.dart';

void main() {
  const prefixes = {
    'quantumdag': AddressPrefix.qdag,
    'quantumdagtest': AddressPrefix.qdagTest,
    'quantumdagdev': AddressPrefix.qdagDev,
    'quantumdagsim': AddressPrefix.qdagSim,
  };

  group('QDAG address vectors (every version, every prefix)', () {
    for (final v in qdagList('addresses')) {
      final name = '${v['name']} ${v['prefix']}';
      test(name, () {
        final prefix = prefixes[v['prefix']]!;
        final decoded = Address.decodeAddress(v['address'], prefix);
        expect(decoded.prefix, prefix);
        expect(decoded.version, v['version']);
        expect(decoded.scriptAddress().hex, v['payload']);
        expect(decoded.encoded, v['address']);

        // Encoding from the payload gives QDAG's string back.
        final payload = hexToBytes(v['payload']);
        final built = switch (v['version'] as int) {
          kAddressIdPubKey =>
            Address.publicKey(prefix: prefix, publicKey: payload),
          kAddressIdPubKeyECDSA =>
            Address.pubKeyECDSA(prefix: prefix, publicKey: payload),
          kAddressIdPubKeyHash =>
            Address.pubKeyHash(prefix: prefix, hash: payload),
          kAddressIdPubKeyHashECDSA =>
            Address.pubKeyHashECDSA(prefix: prefix, hash: payload),
          kAddressIdPubKeyHashMLDSA44 => Address.pubKeyHashMLDSA(
              prefix: prefix, level: MlDsaLevel.mldsa44, hash: payload),
          kAddressIdPubKeyHashMLDSA65 => Address.pubKeyHashMLDSA(
              prefix: prefix, level: MlDsaLevel.mldsa65, hash: payload),
          kAddressIdPubKeyHashMLDSA87 => Address.pubKeyHashMLDSA(
              prefix: prefix, level: MlDsaLevel.mldsa87, hash: payload),
          kAddressIdScriptHash =>
            Address.scriptHash(prefix: prefix, hash: payload),
          _ => throw StateError('unexpected version'),
        };
        expect(built.encoded, v['address']);
        expect(payToAddressScript(built).scriptPublicKey.hex,
            v['scriptPublicKey']);
        expect(payToAddressScript(built).version, 0);
      });
    }
  });

  group('QDAG util/address_test.go', () {
    final cases = {
      'quantumdag:qr35ennsep3hxfe7lnz5ee7j5jgmkjswsn35ennsep3hxfe7ln35c0gar6j3v': (
        kAddressIdPubKey,
        'e34cce70c86373273efcc54ce7d2a491bb4a0e84e34cce70c86373273efce34c',
      ),
      'quantumdag:qq80qvqs0lfxuzmt7sz3909ze6camq9d4t35ennsep3hxfe7ln35cwdjxujzl': (
        kAddressIdPubKey,
        '0ef030107fd26e0b6bf40512bca2ceb1dd80adaae34cce70c86373273efce34c',
      ),
      'quantumdagtest:qputx94qseratdmjs0j395mq8u03er0x3l35ennsep3hxfe7ln35c696m5x93':
          (
        kAddressIdPubKey,
        '78b316a08647d5b77283e512d3603f1f1c8de68fe34cce70c86373273efce34c',
      ),
      'quantumdag:qyp0r5mcq4rd5grj3652ra09u5dcgwqq9ntuswp247nama5quyj40eqjedhe8ad':
          (
        kAddressIdPubKeyECDSA,
        '02f1d3780546da20728ea8a1f5e5e51b8438002cd7c8382aafa7ddf680e12557e4',
      ),
      'quantumdag:prq20q4qd9ulr044cauyy9wtpeupqpjv67pn2vyc6acly7xqkrjdzen4dvxfd': (
        kAddressIdScriptHash,
        'c0a782a06979f1beb5c7784215cb0e7810064cd783353098d771f278c0b0e4d1',
      ),
      'quantumdag:pr5vxqxg0xrwl2zvxlq9rxffqx00sm44kn5vxqxg0xrwl2zvxl5vxxn77r4ej': (
        kAddressIdScriptHash,
        'e8c300c87986efa84c37c0519929019ef86eb5b4e8c300c87986efa84c37e8c3',
      ),
    };
    cases.forEach((address, expected) {
      test(address, () {
        final decoded = Address.decodeAddress(address);
        expect(decoded.version, expected.$1);
        expect(decoded.scriptAddress().hex, expected.$2);
        expect(decoded.encoded, address);
      });
    });

    test('p2pk bad checksum', () {
      expect(
        () => Address.decodeAddress(
            'quantumdag:qr35ennsep3hxfe7lnz5ee7j5jgmkjswss74as46gx'),
        throwsA(anything),
      );
    });
  });

  group('validation', () {
    String encode(String prefix, int version, int payloadLength) {
      // Bypass the typed constructors to produce payloads QDAG rejects.
      final data = Uint8List(payloadLength + 1)..[0] = version;
      return bech32.bech32
          .encode(bech32.Bech32(prefix, bech32.bytesToWords(data)));
    }

    test('rejects a payload of the wrong length for each version', () {
      for (final (version, good) in [
        (kAddressIdPubKey, 32),
        (kAddressIdPubKeyECDSA, 33),
        (kAddressIdPubKeyHash, 32),
        (kAddressIdPubKeyHashECDSA, 32),
        (kAddressIdPubKeyHashMLDSA44, 32),
        (kAddressIdPubKeyHashMLDSA65, 32),
        (kAddressIdPubKeyHashMLDSA87, 32),
        (kAddressIdScriptHash, 32),
      ]) {
        expect(Address.decodeAddress(encode('quantumdag', version, good)).version,
            version);
        for (final bad in [good - 1, good + 1]) {
          expect(
            () => Address.decodeAddress(encode('quantumdag', version, bad)),
            throwsA(isA<InvalidAddressException>()),
            reason: 'version $version, $bad bytes',
          );
        }
      }
    });

    test('rejects unknown versions', () {
      // 0x0a, QDAG's multisig script hash, is left out on purpose: its outputs
      // are single-key P2PKH scripts of the hash, which no multisig can spend.
      for (final version in [0x07, 0x0a, 0xff]) {
        expect(
          () => Address.decodeAddress(encode('quantumdag', version, 32)),
          throwsA(isA<UnknownAddressTypeException>()),
        );
      }
    });

    test('a multisig address must hold a multisig script', () {
      expect(
        () => Address.decodeAddress(encode('quantumdag', kAddressIdMultiSig, 32)),
        throwsA(isA<InvalidAddressException>()),
      );
    });

    test('rejects unknown prefixes, including the old testnet typo', () {
      for (final prefix in ['hooosattest', 'kaspa', 'qdagx']) {
        expect(
          () => Address.decodeAddress(encode(prefix, 0, 32)),
          throwsA(anything),
        );
      }
    });

    test('checks the expected prefix', () {
      final address = encode('quantumdagtest', kAddressIdPubKeyHashMLDSA44, 32);
      expect(Address.isValid(address, AddressPrefix.qdagTest), isTrue);
      expect(Address.isValid(address, AddressPrefix.qdag), isFalse);
    });

    test('network prefixes match QDAG', () {
      expect(AddressPrefix.qdag.toString(), 'quantumdag');
      expect(AddressPrefix.qdagTest.toString(), 'quantumdagtest');
      expect(AddressPrefix.qdagDev.toString(), 'quantumdagdev');
      expect(AddressPrefix.qdagSim.toString(), 'quantumdagsim');
      for (final prefix in AddressPrefix.values.skip(1)) {
        expect(AddressPrefix.parseBech32Prefix(prefix.toString()), prefix);
      }
      expect(
          addressPrefixForNetwork(QdagNetwork.devnet).toString(), 'quantumdag');
    });

    test('stored "quantumdagdev:" addresses still load and re-encode as quantumdagdev',
        () {
      final legacy = encode('quantumdagdev', kAddressIdPubKey, 32);
      final decoded = Address.decodeAddress(legacy);
      expect(decoded.prefix, AddressPrefix.qdagDev);
      expect(decoded.encoded, startsWith('quantumdagdev:'));
    });
  });
}
