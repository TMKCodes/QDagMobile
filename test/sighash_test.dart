import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/qdag/transaction/mass_calculator.dart';

import 'support/qdag_vectors.dart';
import 'support/tx_json.dart';

/// QDAG's reference transaction spends one input of each single-sig type;
/// its sighashes, signature scripts and mass come from QDAG's own packages.
void main() {
  final vectors = qdagList('sighashes');
  final unsigned = txFromHarnessJson(qdagVectors['unsignedTx']);
  final signed = txFromHarnessJson(qdagVectors['signedTx']);

  test('the reference transaction covers every spend type', () {
    expect(vectors.map((v) => v['type']).toSet(),
        InputSpendType.values.map((t) => t.name).toSet());
  });

  test('the transaction id equals QDAG, before and after signing', () {
    expect(transactionId(signed), qdagVectors['signedTxId']);
    expect(transactionId(unsigned), qdagVectors['signedTxId']);
  });

  group('sighash', () {
    final reused = SighashReusedValues();
    for (final (index, v) in vectors.indexed) {
      test('${v['type']}: Schnorr, ECDSA and ML-DSA sighashes equal QDAG',
          () {
        Uint8List sighash(
          Uint8List Function({
            required Transaction tx,
            required int inputIndex,
            required SigHashType hashType,
            required SighashReusedValues sighashReusedValues,
          }) calculate,
        ) =>
            calculate(
              tx: unsigned,
              inputIndex: index,
              hashType: SigHashType.sigHashAll,
              sighashReusedValues: reused,
            );

        expect(sighash(calculateSignatureHashSchnorr).hex, v['schnorr']);
        expect(sighash(calculateSignatureHashECDSA).hex, v['ecdsa']);
        for (final level in MlDsaLevel.values) {
          expect(
            calculateSignatureHashMLDSA(
              level: level,
              tx: unsigned,
              inputIndex: index,
              hashType: SigHashType.sigHashAll,
              sighashReusedValues: reused,
            ).hex,
            v['mldsa${level.number}'],
          );
        }
      });
    }

    test('the payload of a data transaction is part of the sighash', () {
      Uint8List sighash(Transaction tx) => calculateSignatureHashSchnorr(
            tx: tx,
            inputIndex: 0,
            hashType: SigHashType.sigHashAll,
            sighashReusedValues: SighashReusedValues(),
          );
      final payload = hexToBytes(qdagVectors['payloadHex']);
      final data = unsigned.copyWith(
        subnetworkId: Uint8List(20)..[0] = 3,
        payload: payload,
      );
      expect(sighash(data).hex, qdagVectors['payloadSighash']);
      // Not covered by the signature on the native subnetwork.
      expect(() => sighash(unsigned.copyWith(payload: payload)),
          throwsArgumentError);
    });

    test('signature scripts are not part of the sighash', () {
      for (var i = 0; i < signed.inputs.length; i++) {
        expect(
          calculateSignatureHashSchnorr(
            tx: signed,
            inputIndex: i,
            hashType: SigHashType.sigHashAll,
            sighashReusedValues: SighashReusedValues(),
          ).hex,
          vectors[i]['schnorr'],
        );
      }
    });
  });

  group('signature scripts and mass', () {
    for (final (index, v) in vectors.indexed) {
      final type = InputSpendType.values.byName(v['type']);
      test('${type.name} signature script is ${v['signatureScriptSize']} bytes',
          () {
        expect(type.signatureScriptSize, v['signatureScriptSize']);
        expect(signed.inputs[index].signatureScript.length,
            v['signatureScriptSize']);
        expect(type.sigOpCount, signed.inputs[index].sigOpCount);
      });
    }

    test('the compute mass of QDAG\'s signed transaction equals util/txmass',
        () {
      final calculator = MassCalculator.defaultCalculator;
      expect(calculator.calcTxComputeMass(tx: signed),
          qdagVectors['signedTxMass']);

      // The same mass from the per-part helpers the input selection uses.
      var mass = calculator.baseComputeMass;
      for (final v in vectors) {
        mass += calculator
            .inputComputeMass(InputSpendType.values.byName(v['type']));
      }
      for (final output in signed.outputs) {
        mass += calculator
            .outputComputeMass(output.scriptPublicKey.scriptPublicKey.length);
      }
      expect(mass, qdagVectors['signedTxMass']);
    });

    test(
        'per-input mass: P2PK 1118, P2PKH ~1151, P2SH ~1189, ML-DSA '
        '4791/4829, 6320/6358, 8278/8316',
        () {
      final calculator = MassCalculator.defaultCalculator;
      expect(calculator.inputComputeMass(InputSpendType.p2pkSchnorr), 1118);
      expect(calculator.inputComputeMass(InputSpendType.p2pkhSchnorr), 1151);
      expect(calculator.inputComputeMass(InputSpendType.p2pkhEcdsa), 1152);
      expect(calculator.inputComputeMass(InputSpendType.p2shSchnorr), 1189);
      expect(calculator.inputComputeMass(InputSpendType.p2shEcdsa), 1190);
      expect(calculator.inputComputeMass(InputSpendType.p2pkhMldsa44), 4791);
      expect(calculator.inputComputeMass(InputSpendType.p2shMldsa44), 4829);
      expect(calculator.inputComputeMass(InputSpendType.p2pkhMldsa65), 6320);
      expect(calculator.inputComputeMass(InputSpendType.p2shMldsa65), 6358);
      expect(calculator.inputComputeMass(InputSpendType.p2pkhMldsa87), 8278);
      expect(calculator.inputComputeMass(InputSpendType.p2shMldsa87), 8316);
      // A 37-byte P2PKH output and a 35-byte P2SH output.
      expect(calculator.outputComputeMass(37), 445);
      expect(calculator.outputComputeMass(35), 423);
    });
  });
}
