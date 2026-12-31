import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/bip39/bip39.dart' as bip39;
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/qdag/pq/mldsa_derivation.dart';
import 'package:quantumdag_mobile/qdag/transaction/mass_calculator.dart';
import 'package:quantumdag_mobile/qdag/transaction/txscript.dart';

import 'support/multisig_vectors.dart';
import 'support/qdag_vectors.dart';
import 'support/tx_json.dart';

void main() {
  final cosigners = qdagMultisigList('cosigners');
  final seeds = [
    for (final c in cosigners) bip39.mnemonicToSeed(c['mnemonic'] as String),
  ];
  final m = qdagMultisigVectors['minimumSignatures'] as int;

  MultiSigWallet walletFor({required bool ecdsa}) => MultiSigWallet(
    extendedPublicKeys: [
      for (final c in cosigners) c['extendedPublicKey'] as String,
    ],
    minimumSignatures: m,
    ecdsa: ecdsa,
    mldsaPools: vectorMldsaPools(),
  );

  group('multisig cosigner keys', () {
    for (final (i, c) in cosigners.indexed) {
      test('mnemonic $i', () {
        expect(
          multiSigExtendedPublicKeyFromSeed(seeds[i], networkType: qdagMainnet),
          c['extendedPublicKey'],
        );
        expect(
          multiSigExtendedPublicKeyFromSeed(seeds[i], networkType: qdagTestnet),
          c['testnetExtendedPublicKey'],
        );
        expect(
          HdWallet.hdPublicKeyFromSeed(seeds[i], networkType: qdagMainnet),
          c['singleSigExtendedPublicKey'],
        );
        for (final level in MlDsaLevel.values) {
          for (final keychain in [0, 1]) {
            final hashes = vectorMldsaHashes(c, level, keychain);
            expect(hashes, hasLength(3));
            for (final (index, hash) in hashes.indexed) {
              expect(
                mldsaPublicKeyHash(
                  level,
                  seeds[i],
                  typeIndex: keychain,
                  index: index,
                  multisig: true,
                ),
                hash,
              );
            }
          }
        }
      });
    }
  });

  test('cosigners are ordered by their extended public keys', () {
    final view = walletFor(ecdsa: false).forNetwork(QdagNetwork.mainnet);
    expect(
      view.sortedExtendedPublicKeys,
      qdagMultisigVectors['sortedExtendedPublicKeys'],
    );
  });

  group('direct multisig addresses', () {
    for (final v in qdagMultisigList('addresses')) {
      final ecdsa = v['ecdsa'] as bool;
      final (c, k, i) = (
        v['cosigner'] as int,
        v['keychain'] as int,
        v['index'] as int,
      );
      test('${ecdsa ? 'ECDSA' : 'Schnorr'} m/$c/$k/$i', () {
        final wallet = walletFor(ecdsa: ecdsa);
        final mainnet = wallet.forNetwork(QdagNetwork.mainnet);
        final address = mainnet.addressAt(cosigner: c, keychain: k, index: i);
        expect(address.encoded, v['address']);
        expect(payToAddressScriptBytes(address).hex, v['scriptPublicKey']);

        final testnet = wallet.forNetwork(QdagNetwork.testnet);
        expect(
          testnet.addressAt(cosigner: c, keychain: k, index: i).encoded,
          v['testnetAddress'],
        );

        final path = multiSigDerivationPath(cosigner: c, keychain: k, index: i);
        expect(
          mainnet.derivedExtendedPublicKeys(path),
          v['derivedExtendedPublicKeys'],
        );

        final decoded = Address.decodeAddress(v['address'] as String);
        expect(decoded.isMultiSig, isTrue);
        expect(decoded.encoded, v['address']);
        final script = parseMultiSigScript(decoded.scriptAddress())!;
        expect(script.minimumSignatures, m);
        expect(script.ecdsa, ecdsa);
        expect(
          extractScriptPublicKeyAddress(
            ScriptPublicKey(
              scriptPublicKey: hexToBytes(v['scriptPublicKey'] as String),
              version: 0,
            ),
            AddressPrefix.qdag,
          )?.encoded,
          v['address'],
        );
      });
    }
  });

  group('ML-DSA multisig addresses', () {
    for (final v in qdagMultisigList('mldsaAddresses')) {
      final level = vectorLevel(v);
      final (k, i) = (v['keychain'] as int, v['index'] as int);
      test('${level.label} m/$k/$i', () {
        final view = walletFor(ecdsa: false).forNetwork(QdagNetwork.mainnet);
        final redeemScript = view.mldsaRedeemScriptAt(
          level,
          keychain: k,
          index: i,
        )!;
        expect(redeemScript.hex, v['redeemScript']);
        expect(redeemScript.length, mldsaMultiSigRedeemScriptSize(3));
        expect(
          view.mldsaAddressAt(level, keychain: k, index: i)!.encoded,
          v['address'],
        );
        final parsed = parseMLDSAMultiSigRedeemScript(redeemScript)!;
        expect(parsed.level, level);
        expect(parsed.minimumSignatures, m);
        expect(parsed.publicKeyHashes, hasLength(3));
      });
    }
  });

  group('partially signed transactions round-trip qdagwallet bytes', () {
    for (final v in qdagMultisigList('pskts')) {
      for (final stage in ['unsigned', 'signedBy0', 'signedBy01']) {
        test('${v['name']} $stage', () {
          final hex = v[stage] as String;
          final pskt = PartiallySignedTransaction.deserialize(hexToBytes(hex));
          expect(pskt.serialize().hex, hex);
          expect(pskt.isFullySigned, stage == 'signedBy01');
          expect(decodePsktsFromHex('$hex\n').single.serialize().hex, hex);
        });
      }
    }
  });

  multisigSigningTests(seeds: seeds, walletFor: walletFor);

  group('ML-DSA cosigner key files', () {
    MultiSigWallet withoutPools() => MultiSigWallet(
      extendedPublicKeys: walletFor(ecdsa: false).extendedPublicKeys,
      minimumSignatures: m,
      ecdsa: false,
    );
    String keyFile(MlDsaLevel level) =>
        (qdagMultisigVectors['mldsaKeyFiles'] as Map)['${level.number}']
            as String;

    void expectPools(
      Map<String, MLDSACosignerPool> actual,
      Map<String, MLDSACosignerPool> expected,
    ) {
      expect(actual.keys.toSet(), expected.keys.toSet());
      for (final e in expected.entries) {
        expect(actual[e.key]!.toJson(), e.value.toJson());
      }
    }

    for (final level in MlDsaLevel.values) {
      test('the app imports qdagwallet\'s ${level.label} file', () {
        final result = importMLDSACosignerKeys(
          withoutPools(),
          keyFile(level),
          QdagNetwork.mainnet,
        );
        expect(result.added, 3);
        expect(result.level, level);
        expectPools(
          result.wallet.poolsOf(level),
          walletFor(ecdsa: false).poolsOf(level),
        );
        for (final other in MlDsaLevel.values) {
          if (other != level) expect(result.wallet.poolsOf(other), isEmpty);
        }
        expect(
          importMLDSACosignerKeys(
            result.wallet,
            keyFile(level),
            QdagNetwork.mainnet,
          ).added,
          0,
        );
      });
    }

    test('importing one level after another keeps them all', () {
      var wallet = withoutPools();
      for (final level in MlDsaLevel.values) {
        wallet = importMLDSACosignerKeys(
          wallet,
          keyFile(level),
          QdagNetwork.mainnet,
        ).wallet;
      }
      for (final level in MlDsaLevel.values) {
        expectPools(
          wallet.poolsOf(level),
          walletFor(ecdsa: false).poolsOf(level),
        );
      }
    });

    test('each key chain keeps the longer pool', () {
      const level = MlDsaLevel.mldsa65;
      final full = walletFor(ecdsa: false);
      final key = full.extendedPublicKeys.first;
      final pool = full.poolsOf(level)[key]!;
      MultiSigWallet holding(int external, int internal) =>
          withoutPools().copyWith(
            mldsaPools: {
              level: {
                key: MLDSACosignerPool(
                  external: pool.external.take(external).toList(),
                  internal: pool.internal.take(internal).toList(),
                ),
              },
            },
          );
      final result = importMLDSACosignerKeys(
        holding(3, 1),
        exportMLDSACosignerKeys(level, holding(1, 3), QdagNetwork.mainnet),
        QdagNetwork.mainnet,
      );
      expect(result.added, 1);
      expect(result.wallet.poolsOf(level)[key]!.toJson(), pool.toJson());
    });

    test('files for another network or wallet are refused', () {
      final file = keyFile(MlDsaLevel.mldsa65);
      void refused(
        MultiSigWallet wallet,
        String contents, [
        QdagNetwork network = QdagNetwork.mainnet,
      ]) => expect(
        () => importMLDSACosignerKeys(wallet, contents, network),
        throwsFormatException,
      );
      refused(withoutPools(), file, QdagNetwork.testnet);
      refused(
        MultiSigWallet(
          extendedPublicKeys: [
            cosigners[0]['extendedPublicKey'] as String,
            cosigners[1]['extendedPublicKey'] as String,
          ],
          minimumSignatures: 1,
          ecdsa: false,
        ),
        file,
      );
      refused(withoutPools(), 'not json');
      refused(withoutPools(), '{"network": "quantumdag-mainnet"}');
      // One file holds one level.
      refused(
        withoutPools(),
        jsonEncode({
          ...jsonDecode(file) as Map<String, dynamic>,
          ...jsonDecode(keyFile(MlDsaLevel.mldsa87)) as Map<String, dynamic>,
        }),
      );
    });

    test('a pool that disagrees with the one held is refused', () {
      const level = MlDsaLevel.mldsa87;
      final full = walletFor(ecdsa: false);
      final key = full.extendedPublicKeys.first;
      final pool = full.poolsOf(level)[key]!;
      expect(
        () => importMLDSACosignerKeys(
          full.copyWith(
            mldsaPools: {
              level: {
                key: MLDSACosignerPool(
                  external: [pool.external[1], ...pool.external.skip(1)],
                  internal: pool.internal,
                ),
              },
            },
          ),
          keyFile(level),
          QdagNetwork.mainnet,
        ),
        throwsFormatException,
      );
    });

    test('a stored wallet keeps its keys, one from before ML-DSA-65 too', () {
      final full = walletFor(ecdsa: false);
      final json = jsonDecode(jsonEncode(full.toJson())) as Map;
      final restored = MultiSigWallet.fromJson(json.cast());
      for (final level in MlDsaLevel.values) {
        expectPools(restored.poolsOf(level), full.poolsOf(level));
      }
      // What the app stored when it only knew ML-DSA-44.
      final old = MultiSigWallet.fromJson({
        'extendedPublicKeys': full.extendedPublicKeys,
        'minimumSignatures': m,
        'ecdsa': false,
        'mldsa44Pools': json['mldsa44Pools'],
      });
      expectPools(
        old.poolsOf(MlDsaLevel.mldsa44),
        full.poolsOf(MlDsaLevel.mldsa44),
      );
      expect(old.poolsOf(MlDsaLevel.mldsa65), isEmpty);
      expect(old.poolsOf(MlDsaLevel.mldsa87), isEmpty);
    });

    test('qdagwallet imports the app\'s files (tools/qdag_harness)', () async {
      if (!Directory('../QuantumDAG').existsSync()) {
        markTestSkipped('../QuantumDAG is not checked out');
        return;
      }
      final full = walletFor(ecdsa: false);
      for (final level in MlDsaLevel.values) {
        final file = File('build/qdag_harness/mldsa${level.number}_keys.json')
          ..createSync(recursive: true)
          ..writeAsStringSync(
            exportMLDSACosignerKeys(level, full, QdagNetwork.mainnet),
          );
        final result = await Process.run('go', [
          'run',
          '.',
          'mldsa-import',
          '${level.number}',
          file.absolute.path,
        ], workingDirectory: 'tools/qdag_harness');
        expect(result.exitCode, 0, reason: '${result.stdout}${result.stderr}');
        final report = jsonDecode(result.stdout as String) as Map;
        expect(report['added'], 3);
        final imported = (report['cosigners'] as Map).cast<String, dynamic>();
        for (final e in full.poolsOf(level).entries) {
          expect(
            imported[e.key]['external'],
            e.value.external.map((h) => h.hex),
          );
          expect(
            imported[e.key]['internal'],
            e.value.internal.map((h) => h.hex),
          );
        }
      }
    }, timeout: const Timeout(Duration(minutes: 5)));
  });
}

PartiallySignedTransaction _qdag(Map<String, dynamic> v, String stage) =>
    PartiallySignedTransaction.deserialize(hexToBytes(v[stage] as String));

void multisigSigningTests({
  required List<Uint8List> seeds,
  required MultiSigWallet Function({required bool ecdsa}) walletFor,
}) {
  int sign(PartiallySignedTransaction pskt, int cosigner) =>
      signPskt(pskt, bip39Seed: seeds[cosigner], network: QdagNetwork.mainnet);

  Transaction extracted(Map<String, dynamic> v) =>
      txFromHarnessJson((v['extracted'] as Map).cast<String, dynamic>());

  int mass(Transaction tx) =>
      MassCalculator.defaultCalculator.calcTxComputeMass(tx: tx);

  group('signing qdagwallet transactions', () {
    for (final v in qdagMultisigList('pskts')) {
      final name = v['name'] as String;
      final ecdsa = v['ecdsa'] as bool;

      test('$name: the app builds qdagwallet\'s unsigned transaction', () {
        final unsigned = _qdag(v, 'unsigned');
        final view = walletFor(ecdsa: ecdsa).forNetwork(QdagNetwork.mainnet);
        final tx = psktToTransaction(unsigned, prefix: AddressPrefix.qdag);
        final rebuilt = createUnsignedPskt(
          tx: tx,
          wallet: view,
          coinOf: (input) {
            final i = tx.inputs.indexOf(input);
            return MultiSigCoin(
              derivationPath: unsigned.inputs[i].derivationPath,
              redeemScript: unsigned.inputs[i].redeemScript,
            );
          },
        );
        expect(rebuilt.serialize().hex, v['unsigned']);
      });

      test('$name: cosigners 0 and 1 sign in the app as in qdagwallet', () {
        final pskt = _qdag(v, 'unsigned');
        expect(sign(pskt, 0), 2);
        final qdagSignedBy0 = _qdag(v, 'signedBy0');
        expect(pskt.unsignedKey, qdagSignedBy0.unsignedKey);
        for (final (i, input) in pskt.inputs.indexed) {
          for (final (slot, pair) in input.pairs.indexed) {
            expect(
              pair.signature == null,
              qdagSignedBy0.inputs[i].pairs[slot].signature == null,
            );
          }
          expect(pskt.tx.inputs[i].sigOpCount, 3);
        }
        expect(pskt.isFullySigned, isFalse);
        expect(sign(pskt, 1), 2);
        expect(pskt.isFullySigned, isTrue);

        final tx = extractTransaction(pskt, prefix: AddressPrefix.qdag);
        final qdagTx = extracted(v);
        for (final (i, input) in tx.inputs.indexed) {
          expect(
            input.signatureScript.length,
            qdagTx.inputs[i].signatureScript.length,
          );
          expect(input.sigOpCount, qdagTx.inputs[i].sigOpCount);
        }
        expect(mass(tx), v['mass']);
      });

      test('$name: the app finishes a transaction qdagwallet started', () {
        final pskt = _qdag(v, 'signedBy0');
        expect(sign(pskt, 2), 2);
        expect(pskt.isFullySigned, isTrue);
        final tx = extractTransaction(pskt, prefix: AddressPrefix.qdag);
        expect(mass(tx), v['mass']);
      });

      test('$name: the app extracts what qdagwallet signed', () {
        final tx = extractTransaction(
          _qdag(v, 'signedBy01'),
          prefix: AddressPrefix.qdag,
        );
        expect(txToHarnessJson(tx), txToHarnessJson(extracted(v)));
      });

      test('$name: input sizes match the signed transaction', () {
        final wallet = walletFor(ecdsa: ecdsa);
        final unsigned = _qdag(v, 'unsigned');
        for (final (i, input) in extracted(v).inputs.indexed) {
          final spend = multiSigSpendFor(
            wallet,
            MultiSigCoin(
              derivationPath: unsigned.inputs[i].derivationPath,
              redeemScript: unsigned.inputs[i].redeemScript,
            ),
          );
          expect(spend.signatureScriptSize, input.signatureScript.length);
          expect(spend.sigOpCount, input.sigOpCount);
        }
      });

      test('$name: copies signed apart merge', () {
        final a = _qdag(v, 'unsigned');
        final b = _qdag(v, 'unsigned');
        sign(a, 0);
        sign(b, 2);
        expect(mergePskt(a, b), 2);
        expect(a.isFullySigned, isTrue);
        expect(mergePskt(a, b), 0);
      });
    }

    test('a wallet that is not a cosigner cannot sign', () {
      final pskt = _qdag(qdagMultisigList('pskts').first, 'unsigned');
      final stranger = bip39.mnemonicToSeed(
        'zoo zoo zoo zoo zoo zoo zoo zoo zoo zoo zoo wrong',
      );
      expect(
        () => signPskt(pskt, bip39Seed: stranger, network: QdagNetwork.mainnet),
        throwsA(isA<MultiSigException>()),
      );
    });

    test('a coin that is not the named keys\' multisig is refused', () {
      final pskt = _qdag(qdagMultisigList('pskts').first, 'unsigned');
      // The coin at m/1/1/7 under the signers of m/0/0/0.
      final tampered = PartiallySignedTransaction(
        tx: pskt.tx,
        inputs: [
          PartiallySignedInput(
            prevOutput: pskt.inputs[1].prevOutput,
            minimumSignatures: pskt.inputs[0].minimumSignatures,
            pairs: pskt.inputs[0].pairs,
            derivationPath: pskt.inputs[0].derivationPath,
          ),
          pskt.inputs[1],
        ],
      );
      expect(() => sign(tampered, 0), throwsA(isA<MultiSigException>()));
    });
  });

  test('QDAG completes and accepts app-signed multisig transactions '
      '(tools/qdag_harness pskt)', () async {
    if (!Directory('../QuantumDAG').existsSync()) {
      markTestSkipped('../QuantumDAG is not checked out');
      return;
    }
    try {
      Process.runSync('go', ['version']);
    } on ProcessException {
      markTestSkipped('go is not on PATH');
      return;
    }

    // The app signs as cosigner 2; libqdagwallet adds cosigner 0, extracts
    // and validates.
    final cases = <Map<String, dynamic>>[];
    for (final v in qdagMultisigList('pskts')) {
      final pskt = _qdag(v, 'unsigned');
      sign(pskt, 2);
      cases.add({
        'name': v['name'],
        'pskt': pskt.serialize().hex,
        'signWith': [0],
        'ecdsa': v['ecdsa'],
        'mldsaActive': v['mldsa'] != 0,
      });
    }
    final file = File('build/qdag_harness/pskt_cases.json')
      ..createSync(recursive: true)
      ..writeAsStringSync(jsonEncode({'cases': cases}));
    final result = await Process.run('go', [
      'run',
      '.',
      'pskt',
      file.absolute.path,
    ], workingDirectory: 'tools/qdag_harness');
    final stdout = result.stdout as String;
    expect(result.exitCode, 0, reason: '$stdout\n${result.stderr}');
    final results = ((jsonDecode(stdout) as Map)['cases'] as List)
        .cast<Map<String, dynamic>>();
    expect(results, hasLength(cases.length));
    for (final (i, r) in results.indexed) {
      expect(r['valid'], isTrue, reason: jsonEncode(r));
      // The app extracts the same transaction from what libqdagwallet signed.
      final signed = PartiallySignedTransaction.deserialize(
        hexToBytes(r['signed']),
      );
      final tx = extractTransaction(signed, prefix: AddressPrefix.qdag);
      expect(
        txToHarnessJson(tx),
        txToHarnessJson(txFromHarnessJson((r['tx'] as Map).cast())),
        reason: cases[i]['name'] as String,
      );
    }
  }, timeout: const Timeout(Duration(minutes: 10)));
}
