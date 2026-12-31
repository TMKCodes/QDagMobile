import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/qdag/pq/mldsa_derivation.dart';
import 'package:quantumdag_mobile/qdag/transaction/mass_calculator.dart';
import 'package:quantumdag_mobile/qdag/transaction/txscript.dart';

import 'support/qdag_vectors.dart';
import 'support/seed_signer.dart';
import 'support/tx_json.dart';

var _outpoint = 0;

Utxo _utxo(Address address, int sompi) {
  _outpoint++;
  return Utxo(
    address: address.encoded,
    outpoint: Outpoint(
      transactionId: _outpoint.toRadixString(16).padLeft(64, '0'),
      index: _outpoint % 4,
    ),
    utxoEntry: UtxoEntry(
      amount: BigInt.from(sompi),
      scriptPublicKey: payToAddressScript(address),
      blockDaaScore: BigInt.from(1000),
      isCoinbase: false,
    ),
  );
}

void main() {
  final seed = hexToBytes(qdagVectors['bip39Seed']);
  final cases = <Map<String, dynamic>>[];
  final signatures = <Map<String, Object>>[];

  void addCase(
    String name,
    Transaction tx, {
    bool valid = true,
    bool mldsa = true,
  }) {
    cases.add({
      'name': name,
      'expectValid': valid,
      'mldsaActive': mldsa,
      'tx': txToHarnessJson(tx),
      'dartComputeMass': MassCalculator.defaultCalculator.calcTxComputeMass(
        tx: tx,
      ),
    });
  }

  Future<Transaction> sendAll(
    SeedSigner signer,
    List<Address> from, {
    required Address to,
    required Address change,
    int amount = 50000000,
  }) async {
    final service = WalletService(signer: signer, client: VoidQdagClient());
    final utxos = [for (final a in from) _utxo(a, 100000000)];
    final sendTx = service.createSendTx(
      toAddress: to,
      amount: Amount.raw(BigInt.from(amount)),
      spendableUtxos: utxos,
      selectedUtxos: utxos,
      feePerInput: kFeePerInput,
      changeAddress: change,
    );
    final signed = await service.signTransaction(sendTx.tx);

    // The unsigned transaction already had the signed transaction's mass.
    final calculator = MassCalculator.defaultCalculator;
    expect(
      calculator.calcTxComputeMass(tx: signed),
      calculator.calcTxComputeMass(tx: sendTx.tx),
    );
    for (final (i, input) in signed.inputs.indexed) {
      expect(
        input.signatureScript.length,
        signer.spendTypeForAddress(input.address)!.signatureScriptSize,
      );
      expect(input.sigOpCount, 1);
      expect(sendTx.tx.inputs[i].signatureScript.every((b) => b == 0), isTrue);
    }
    return signed;
  }

  test('Schnorr wallet: P2PK, P2PKH, P2SH, ML-DSA P2PKH and P2SH', () async {
    final signer = SeedSigner(seed, HdWalletType.schnorr);
    final signed = await sendAll(
      signer,
      [
        signer.address(0, 0, AddressForm.p2pk),
        signer.address(0, 1, AddressForm.p2pkh),
        signer.address(1, 0, AddressForm.p2sh),
        signer.address(0, 2, AddressForm.mldsa44P2pkh),
        signer.address(1, 3, AddressForm.mldsa44P2sh),
        signer.address(0, 4, AddressForm.mldsa65P2pkh),
        signer.address(1, 5, AddressForm.mldsa65P2sh),
        signer.address(0, 6, AddressForm.mldsa87P2pkh),
        signer.address(1, 7, AddressForm.mldsa87P2sh),
      ],
      to: signer.address(0, 9, AddressForm.mldsa87P2pkh),
      change: signer.address(1, 9, AddressForm.p2sh),
    );
    expect(signed.inputs.map((i) => i.signatureScript.length), [
      66,
      99,
      137,
      3739,
      3777,
      5268,
      5306,
      7226,
      7264,
    ]);
    addCase('schnorr wallet, every form', signed);
    addCase(
      'schnorr wallet, every form, ML-DSA not active',
      signed,
      valid: false,
      mldsa: false,
    );

    for (final (tamperedIndex, level) in [(3, 44), (5, 65), (7, 87)]) {
      final tampered = signed.copyWith(
        inputs: [
          for (final (i, input) in signed.inputs.indexed)
            i == tamperedIndex
                ? input.copyWith(
                    signatureScript: Uint8List.fromList(input.signatureScript)
                      ..[10] ^= 1,
                  )
                : input,
        ],
      );
      addCase('tampered ML-DSA-$level signature', tampered, valid: false);
    }
  });

  test('derives the key of an address once for all its inputs', () async {
    final signer = SeedSigner(seed, HdWalletType.schnorr);
    final a = signer.address(0, 0, AddressForm.p2pk);
    final b = signer.address(0, 2, AddressForm.mldsa44P2pkh);
    final signed = await sendAll(
      signer,
      [a, b, a, b, a],
      to: signer.address(0, 9, AddressForm.mldsa44P2pkh),
      change: signer.address(1, 9, AddressForm.p2sh),
    );
    expect(signer.calls, 2);
    // Every signature stays with its own input; QDAG checks them all.
    expect(signed.inputs.map((i) => i.address), [a, b, a, b, a]);
    addCase('two addresses, inputs mixed', signed);
  });

  test('ECDSA wallet: P2PK, P2PKH, P2SH, ML-DSA P2PKH', () async {
    final signer = SeedSigner(seed, HdWalletType.ecdsa);
    final signed = await sendAll(
      signer,
      [
        signer.address(0, 0, AddressForm.p2pk),
        signer.address(0, 1, AddressForm.p2pkh),
        signer.address(1, 0, AddressForm.p2sh),
        signer.address(0, 2, AddressForm.mldsa44P2pkh),
        signer.address(0, 3, AddressForm.mldsa65P2pkh),
        signer.address(0, 4, AddressForm.mldsa87P2pkh),
      ],
      to: signer.address(0, 5, AddressForm.p2pkh),
      change: signer.address(1, 1, AddressForm.p2pk),
    );
    expect(signed.inputs.map((i) => i.signatureScript.length), [
      66,
      100,
      138,
      3739,
      5268,
      7226,
    ]);
    addCase('ecdsa wallet, every form', signed);
  });

  test(
    'before the fix, an ECDSA wallet signed with Schnorr (confirmation)',
    () async {
      // What WalletAuthNotifier.sign and WalletService._signTransaction did for
      // every wallet: a Schnorr signature over the Schnorr sighash, even for an
      // ECDSA wallet's P2PK-ECDSA (OP_CHECKSIGECDSA) output.
      final signer = SeedSigner(seed, HdWalletType.ecdsa);
      final from = signer.address(0, 0, AddressForm.p2pk);
      final service = WalletService(signer: signer, client: VoidQdagClient());
      final utxo = _utxo(from, 100000000);
      final tx = service
          .createSendTx(
            toAddress: from,
            amount: Amount.raw(BigInt.from(50000000)),
            spendableUtxos: [utxo],
            selectedUtxos: [utxo],
            feePerInput: kFeePerInput,
            changeAddress: from,
          )
          .tx;
      final hash = calculateSignatureHashSchnorr(
        tx: tx,
        inputIndex: 0,
        hashType: SigHashType.sigHashAll,
        sighashReusedValues: SighashReusedValues(),
      );
      final key = HdWallet.forSeed(
        seed,
        type: HdWalletType.ecdsa,
      ).deriveKeyPair(typeIndex: 0, index: 0);
      final signature = signSchnorr(hash: hash, privateKey: key.privateKey);
      final oldStyle = tx.copyWith(
        inputs: [
          tx.inputs.first.copyWith(
            signatureScript: Uint8List.fromList([65, ...signature, 1]),
          ),
        ],
      );
      addCase(
        'old ECDSA-wallet signing (Schnorr for OP_CHECKSIGECDSA)',
        oldStyle,
        valid: false,
      );

      // The fixed path signs the same input with ECDSA.
      addCase('fixed ECDSA-wallet signing', await service.signTransaction(tx));
    },
  );

  // 100,000 grams hold 20 ML-DSA-44, 15 ML-DSA-65 or 11 ML-DSA-87 inputs.
  for (final (level, count, inputMass) in [
    (MlDsaLevel.mldsa44, 20, 4791),
    (MlDsaLevel.mldsa65, 15, 6320),
    (MlDsaLevel.mldsa87, 11, 8278),
  ]) {
    test('${level.label} inputs are selected by mass: $count fit', () async {
      final form = AddressForm.mldsaP2pkh(level);
      final signer = SeedSigner(seed, HdWalletType.schnorr);
      final service = WalletService(signer: signer, client: VoidQdagClient());
      final utxos = [
        for (var i = 0; i < 30; i++)
          _utxo(signer.address(0, i, form), 100000000),
      ];
      final compoundAddress = signer.address(1, 0, form);
      final sendTx = service.createCompoundTx(
        compoundAddress: compoundAddress,
        spendableUtxos: utxos,
        feePerInput: kFeePerInput,
      );
      expect(sendTx.tx.inputs, hasLength(count));
      final mass = MassCalculator.defaultCalculator.calcTxComputeMass(
        tx: sendTx.tx,
      );
      expect(mass, lessThanOrEqualTo(100000));
      // Selection leaves room for a change output, 445 grams.
    expect(mass + inputMass + 445, greaterThan(100000));

      final chunks = service.compoundChunks(utxos, compoundAddress);
      expect(chunks.map((c) => c.length).take(2), [
        count,
        30 - count < count ? 30 - count : count,
      ]);
      expect(chunks.expand((c) => c), hasLength(30));

      // Selection for a payment stops at the mass limit too.
      expect(
        () => service.createSendTx(
          toAddress: compoundAddress,
          amount: Amount.raw(BigInt.from(2500000000)),
          spendableUtxos: utxos,
          feePerInput: kFeePerInput,
          changeAddress: compoundAddress,
        ),
        throwsA(isA<TransactionTooLargeException>()),
      );

      final signed = await service.signTransaction(sendTx.tx);
      addCase('$count ${level.label} inputs', signed);
    }, timeout: const Timeout(Duration(minutes: 5)));
  }

  test('change goes to the highest ML-DSA level among the coins spent', () {
    final signer = SeedSigner(seed, HdWalletType.schnorr);
    final service = WalletService(signer: signer, client: VoidQdagClient());
    final change = signer.address(1, 0, AddressForm.p2pk);
    final to = signer.address(0, 9, AddressForm.p2pkh);
    Address changeOf(MlDsaLevel level) => signer.mldsaChangeAddress(level)!;

    SendTx send(List<Utxo> utxos, {Address? changeAddress}) =>
        service.createSendTx(
          toAddress: to,
          amount: Amount.raw(BigInt.from(50000000)),
          spendableUtxos: utxos,
          selectedUtxos: utxos,
          feePerInput: kFeePerInput,
          changeAddress: changeAddress ?? change,
        );

    Utxo coin(int index, AddressForm form) =>
        _utxo(signer.address(0, index, form), 100000000);

    for (final (forms, level) in [
      ([AddressForm.mldsa44P2pkh, AddressForm.mldsa44P2sh], MlDsaLevel.mldsa44),
      ([AddressForm.mldsa44P2pkh, AddressForm.p2pk], MlDsaLevel.mldsa44),
      ([AddressForm.mldsa65P2sh, AddressForm.mldsa44P2pkh], MlDsaLevel.mldsa65),
      (
        [AddressForm.p2sh, AddressForm.mldsa87P2sh, AddressForm.mldsa65P2pkh],
        MlDsaLevel.mldsa87,
      ),
    ]) {
      final sendTx = send([for (final (i, f) in forms.indexed) coin(i, f)]);
      expect(sendTx.changeAddress, changeOf(level), reason: '$forms');
      expect(
        sendTx.tx.outputs.last.scriptPublicKey,
        payToAddressScript(changeOf(level)),
      );
    }

    expect(send([coin(3, AddressForm.p2pk)]).changeAddress, change);

    // A change address of that level or above is kept as it is.
    final strongChange = signer.address(1, 0, AddressForm.mldsa87P2sh);
    expect(
      send([
        coin(1, AddressForm.mldsa65P2pkh),
      ], changeAddress: strongChange).changeAddress,
      strongChange,
    );
    final weakChange = signer.address(1, 0, AddressForm.mldsa44P2pkh);
    expect(
      send([
        coin(1, AddressForm.mldsa65P2pkh),
      ], changeAddress: weakChange).changeAddress,
      changeOf(MlDsaLevel.mldsa65),
    );

    // The same holds when the builder picks the coins itself.
    final picked = service.createSendTx(
      toAddress: to,
      amount: Amount.raw(BigInt.from(150000000)),
      spendableUtxos: [
        coin(1, AddressForm.p2pk),
        coin(2, AddressForm.mldsa87P2pkh),
        coin(3, AddressForm.p2pk),
      ],
      feePerInput: kFeePerInput,
      changeAddress: change,
    );
    expect(picked.changeAddress, changeOf(MlDsaLevel.mldsa87));
  });

  test('compounding never lowers the ML-DSA level of a coin', () {
    final signer = SeedSigner(seed, HdWalletType.schnorr);
    final service = WalletService(signer: signer, client: VoidQdagClient());
    Uint8List compound(List<AddressForm> forms, AddressForm target) => service
        .createCompoundTx(
          compoundAddress: signer.address(1, 0, target),
          spendableUtxos: [
            for (final (i, form) in forms.indexed)
              _utxo(signer.address(0, i, form), 100000000),
          ],
          feePerInput: kFeePerInput,
        )
        .tx
        .outputs
        .single
        .scriptPublicKey
        .scriptPublicKey;

    expect(
      compound([
        AddressForm.mldsa44P2pkh,
        AddressForm.mldsa65P2sh,
      ], AddressForm.mldsa44P2pkh),
      payToAddressScriptBytes(signer.mldsaChangeAddress(MlDsaLevel.mldsa65)!),
    );
    expect(
      compound([
        AddressForm.mldsa44P2pkh,
        AddressForm.p2pk,
      ], AddressForm.mldsa87P2pkh),
      payToAddressScriptBytes(signer.address(1, 0, AddressForm.mldsa87P2pkh)),
    );
  });

  test(
    'the quantum-safe sweep moves every secp256k1 coin to ML-DSA-87',
    () async {
      final signer = SeedSigner(seed, HdWalletType.schnorr);
      final service = WalletService(signer: signer, client: VoidQdagClient());
      final target = signer.address(1, 4, AddressForm.mldsa87P2pkh);
      final mldsaUtxos = [
        for (final level in MlDsaLevel.values)
          _utxo(signer.address(0, 7, AddressForm.mldsaP2sh(level)), 100000000),
      ];
      final utxos = [
        for (var i = 0; i < 100; i++)
          _utxo(
            signer.address(0, i % 5, AddressForm.secp256k1Forms[i % 3]),
            10000000 + i,
          ),
        ...mldsaUtxos,
      ];

      final chunks = service.quantumSafeSweepChunks(utxos, target);
      expect(
        chunks.expand((c) => c).toSet().intersection(mldsaUtxos.toSet()),
        isEmpty,
      );
      expect(chunks.expand((c) => c), hasLength(100));
      // Up to 83 P2SH-weight inputs fit a chunk; two chunks cover 100.
      expect(chunks, hasLength(2));
      expect(
        () => service.quantumSafeSweepChunks(
          utxos,
          signer.address(0, 0, AddressForm.p2pk),
        ),
        throwsArgumentError,
      );

      final sweep = service.createCompoundTx(
        compoundAddress: target,
        spendableUtxos: chunks.first,
        feePerInput: kFeePerInput,
      );
      expect(sweep.tx.inputs, hasLength(chunks.first.length));
      expect(
        sweep.tx.outputs.single.scriptPublicKey,
        payToAddressScript(target),
      );
      addCase(
        'quantum-safe sweep (${chunks.first.length} secp256k1 inputs)',
        await service.signTransaction(sweep.tx),
      );
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  // ML-DSA multisig inputs are heavy enough that the per-input fee is below the
  // relay minimum of 1 sompi per gram.
  for (final (level, m, n) in [
    (MlDsaLevel.mldsa44, 2, 3),
    (MlDsaLevel.mldsa65, 5, 7),
    (MlDsaLevel.mldsa87, 11, 11),
  ]) {
    test(
      '$m-of-$n ${level.label} multisig signs and pays the relay minimum',
      () {
        final seeds = [
          for (var i = 0; i < n; i++)
            Uint8List.fromList(List.generate(64, (j) => (i * 7 + j) & 0xff)),
        ];
        String keyOf(Uint8List seed) =>
            multiSigExtendedPublicKeyFromSeed(seed, networkType: qdagMainnet);
        List<Uint8List> hashes(Uint8List seed, int keychain) => [
          mldsaPublicKeyHash(
            level,
            seed,
            typeIndex: keychain,
            index: 0,
            multisig: true,
          ),
        ];
        final wallet = MultiSigWallet(
          extendedPublicKeys: [for (final seed in seeds) keyOf(seed)],
          minimumSignatures: m,
          ecdsa: false,
          mldsaPools: {
            level: {
              for (final seed in seeds)
                keyOf(seed): MLDSACosignerPool(
                  external: hashes(seed, 0),
                  internal: hashes(seed, 1),
                ),
            },
          },
        );
        final view = wallet.forNetwork(QdagNetwork.mainnet);
        final from = view.mldsaAddressAt(level, keychain: 0, index: 0)!;
        final change = view.mldsaAddressAt(level, keychain: 1, index: 0)!;
        final coin = MultiSigCoin(
          derivationPath: mldsaMultiSigDerivationPath(keychain: 0, index: 0),
          redeemScript: view.mldsaRedeemScriptAt(level, keychain: 0, index: 0),
        );
        final spend = multiSigSpendFor(wallet, coin);

        final utxo = _utxo(from, 1000000000);
        final builder = TransactionBuilder(
          utxos: [utxo],
          spendTypeFor: (address) => spend,
          feePerInput: kFeePerInput,
          mldsaChangeAddress: (level) => change,
        );
        final tx = builder.createUnsignedTransaction(
          toAddress: from,
          amountRaw: BigInt.from(500000000),
          changeAddress: change,
          preselectedUtxos: [utxo],
        );
        final pskt = createUnsignedPskt(
          tx: tx,
          wallet: view,
          coinOf: (_) => coin,
        );
        for (final seed in seeds.take(m)) {
          signPskt(pskt, bip39Seed: seed, network: QdagNetwork.mainnet);
        }
        expect(pskt.isFullySigned, isTrue);
        final extracted = extractTransaction(pskt, prefix: AddressPrefix.qdag);
        expect(
          extracted.inputs.single.signatureScript.length,
          spend.signatureScriptSize,
        );

        final mass = MassCalculator.defaultCalculator.calcTxComputeMass(
          tx: extracted,
        );
        final paid =
            1000000000 -
            extracted.outputs.fold<int>(0, (sum, o) => sum + o.value.toInt());
        expect(paid, builder.baseFee.raw.toInt());
        expect(paid, greaterThanOrEqualTo(mass));
        expect(paid, greaterThanOrEqualTo(kFeePerInput.toInt()));
        addCase('$m-of-$n ${level.label} multisig', extracted);
      },
      timeout: const Timeout(Duration(minutes: 2)),
    );
  }

  test('mobile ML-DSA signatures verify under CIRCL', () {
    for (final level in MlDsaLevel.values) {
      for (var index = 0; index < 3; index++) {
        final keyPair = mldsaKeyPair(level, seed, typeIndex: 0, index: index);
        final message = blake2b256(Uint8List.fromList([index]));
        signatures.add({
          'level': level.number,
          'publicKey': keyPair.publicKey.hex,
          'message': message.hex,
          'signature': keyPair.sign(message).hex,
        });
      }
    }
  });

  test(
    'QDAG accepts every mobile-signed transaction (tools/qdag_harness)',
    () async {
      final harness = Directory('tools/qdag_harness');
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

      final file = File('build/qdag_harness/cases.json')
        ..createSync(recursive: true);
      file.writeAsStringSync(
        jsonEncode({'cases': cases, 'mldsaSignatures': signatures}),
      );

      final result = await Process.run('go', [
        'run',
        '.',
        'verify',
        file.absolute.path,
      ], workingDirectory: harness.path);
      final stdout = result.stdout as String;
      expect(result.exitCode, 0, reason: '$stdout\n${result.stderr}');

      final report = jsonDecode(stdout) as Map<String, dynamic>;
      final results = (report['cases'] as List).cast<Map<String, dynamic>>();
      expect(results, hasLength(cases.length));
      for (final (i, r) in results.indexed) {
        expect(r['valid'], cases[i]['expectValid'], reason: jsonEncode(r));
        // The app's mass equals QDAG's util/txmass for every transaction.
        expect(r['mass'], cases[i]['dartComputeMass'], reason: r['name']);
      }
      expect(report['mldsaSignatures'], everyElement(isTrue));
      expect(report['mldsaSignatures'], hasLength(signatures.length));
    },
    timeout: const Timeout(Duration(minutes: 10)),
  );
}
