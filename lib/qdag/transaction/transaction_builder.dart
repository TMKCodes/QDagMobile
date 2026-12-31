import 'dart:collection';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';

import '../qdag.dart';
import 'mass_calculator.dart';
import 'txscript.dart';

typedef SpendTypeResolver = InputSpendShape Function(Address address);

/// The wallet's next change address of an ML-DSA level, or null when it has
/// no key of that level there.
typedef MLDSAChangeResolver = Address? Function(MlDsaLevel level);

class TransactionTooLargeException implements Exception {
  final int inputCount;

  TransactionTooLargeException(this.inputCount);

  @override
  String toString() =>
      'The transaction would exceed the standard mass limit with $inputCount '
      'inputs. Compound your UTXOs first.';
}

class TransactionBuilder {
  final List<Utxo> utxos;
  final BigInt feePerInputRaw;
  final Amount priorityFee;

  /// How the wallet spends each UTXO's address. It sizes every input, so the
  /// mass and input selection are those of the signed transaction.
  final SpendTypeResolver spendTypeFor;

  /// Where the change of ML-DSA coins goes; see [changeAddressFor].
  final MLDSAChangeResolver? mldsaChangeAddress;

  final MassCalculator massCalculator;

  BigInt _change = BigInt.zero;
  Amount get change => Amount.raw(_change);

  Address? _changeAddress;
  Address? get changeAddress => _changeAddress;

  BigInt _baseFee = BigInt.zero;
  Amount get baseFee => Amount.raw(_baseFee);

  List<Utxo> _selectedUtxos = <Utxo>[];
  List<Utxo> get selectedUtxos => UnmodifiableListView(_selectedUtxos);

  TransactionBuilder({
    required this.utxos,
    required this.spendTypeFor,
    this.mldsaChangeAddress,
    BigInt? feePerInput,
    Amount? priorityFee,
    MassCalculator? massCalculator,
  })  : feePerInputRaw = feePerInput ?? kFeePerInput,
        priorityFee = priorityFee ?? Amount.zero,
        massCalculator = massCalculator ?? MassCalculator.defaultCalculator;

  InputSpendShape spendTypeForUtxo(Utxo utxo) =>
      spendTypeFor(Address.decodeAddress(utxo.address));

  /// The compute mass of a transaction spending [utxos] to outputs locked by
  /// [outputScripts], once signed.
  int computeMassFor(Iterable<Utxo> utxos, Iterable<Uint8List> outputScripts) {
    var mass = massCalculator.baseComputeMass;
    for (final utxo in utxos) {
      mass += massCalculator.inputComputeMass(spendTypeForUtxo(utxo));
    }
    for (final script in outputScripts) {
      mass += massCalculator.outputComputeMass(script.length);
    }
    return mass;
  }

  /// The highest ML-DSA level among [utxos], null when none is ML-DSA.
  MlDsaLevel? highestMLDSALevel(Iterable<Utxo> utxos) {
    MlDsaLevel? highest;
    for (final utxo in utxos) {
      final level = spendTypeForUtxo(utxo).scheme.mldsaLevel;
      if (level != null && (highest == null || level > highest)) {
        highest = level;
      }
    }
    return highest;
  }

  /// Where the change of spending [utxos] goes: [address], unless it would
  /// protect the change less than the strongest ML-DSA coin among them was.
  /// Then it is the wallet's change address of that coin's level, as
  /// qdagwallet does it.
  Address changeAddressFor(Iterable<Utxo> utxos, Address address) {
    final resolve = mldsaChangeAddress;
    if (resolve == null) return address;
    final highest = highestMLDSALevel(utxos);
    if (highest == null) return address;
    final level = address.mldsaLevel ?? spendTypeFor(address).scheme.mldsaLevel;
    if (level != null && !(highest > level)) return address;
    return resolve(highest) ?? address;
  }

  /// The base fee of a transaction spending [utxos] to [outputScripts]:
  /// [feePerInputRaw] per input, or the relay minimum of 1 sompi per gram of
  /// mass where that is more. Only multisig inputs and outputs, which can weigh
  /// tens of thousands of grams, reach it.
  BigInt baseFeeFor(Iterable<Utxo> utxos, Iterable<Uint8List> outputScripts) =>
      _baseFeeForMass(utxos.length, computeMassFor(utxos, outputScripts));

  BigInt _baseFeeForMass(int inputCount, int mass) {
    final perInput = feePerInputRaw * BigInt.from(inputCount);
    final relayMinimum = BigInt.from(mass);
    return perInput > relayMinimum ? perInput : relayMinimum;
  }

  /// The longest prefix of [candidates] a transaction to [outputScripts] can
  /// spend within the standard mass limit.
  List<Utxo> takeWithinMassLimit(
    Iterable<Utxo> candidates,
    Iterable<Uint8List> outputScripts,
  ) {
    final limit = kMaximumStandardTransactionMass.toInt();
    var mass = computeMassFor(const [], outputScripts);
    final taken = <Utxo>[];
    for (final utxo in candidates) {
      mass += massCalculator.inputComputeMass(spendTypeForUtxo(utxo));
      if (mass > limit) {
        break;
      }
      taken.add(utxo);
    }
    return taken;
  }

  Transaction? rebuildTransaction(
    ApiTransaction tx, {
    required Address toAddress,
    required Address changeAddress,
  }) {
    final amountRaw = BigInt.from(tx.outputs.first.amount);

    final utxoMap = tx.inputs
        .map(
          (input) => (
            input.previousOutpointHash,
            input.previousOutpointIndex.toInt(),
          ),
        )
        .toSet();
    final txUtxos = <Utxo>[];
    for (final utxo in utxos) {
      final outpoint = (utxo.outpoint.transactionId, utxo.outpoint.index);
      if (utxoMap.contains(outpoint)) {
        txUtxos.add(utxo);
        utxoMap.remove(outpoint);
        if (utxoMap.isEmpty) {
          break;
        }
      }
    }

    while (true) {
      try {
        final tx = createUnsignedTransaction(
          toAddress: toAddress,
          amountRaw: amountRaw,
          changeAddress: changeAddress,
          preselectedUtxos: txUtxos,
        );
        return tx;
      } on TransactionTooLargeException {
        return null;
      } catch (e) {
        if (utxos.length == txUtxos.length) {
          // Not enough funds
          rethrow;
        }
        final newUtxo = utxos.firstWhere(
          (utxo) => !txUtxos.contains(utxo),
        );
        txUtxos.add(newUtxo);
      }
    }
  }

  Transaction createUnsignedTransaction({
    required Address toAddress,
    required BigInt amountRaw,
    required Address changeAddress,
    List<Utxo>? preselectedUtxos,
  }) {
    final toScript = payToAddressScriptBytes(toAddress);
    if (preselectedUtxos != null) {
      changeAddress = changeAddressFor(preselectedUtxos, changeAddress);
    }
    // The coins picked decide the change address, so leave room for the
    // largest one it can be.
    final changeScripts = [
      payToAddressScriptBytes(changeAddress),
      if (preselectedUtxos == null)
        for (final level in MlDsaLevel.values)
          if (mldsaChangeAddress?.call(level) case final address?)
            payToAddressScriptBytes(address),
    ];
    final outputScripts = [
      toScript,
      changeScripts.reduce((a, b) => a.length >= b.length ? a : b),
    ];
    _selectedUtxos = preselectedUtxos != null
        ? _userSelectedUtxos(
            userSelectedUtxos: preselectedUtxos,
            spendAmountRaw: amountRaw,
            outputScripts: outputScripts,
          )
        : _selectUtxos(spendAmount: amountRaw, outputScripts: outputScripts);

    if (preselectedUtxos == null) {
      changeAddress = changeAddressFor(_selectedUtxos, changeAddress);
    }

    final baseFeeRaw = baseFeeFor(_selectedUtxos, outputScripts);
    final changeAmount = _getChangeAmountRaw(
      selectedUtxos: _selectedUtxos,
      spendAmount: amountRaw,
      baseFeeRaw: baseFeeRaw,
    );

    final hasChange = changeAmount >= kMinChangeTarget ||
        changeAmount >= amountRaw ~/ BigInt.two;

    final payments = <Address, Int64>{
      toAddress: amountRaw.toInt64(),
      if (hasChange) changeAddress: changeAmount.toInt64(),
    };

    if (hasChange) {
      _change = changeAmount;
      _changeAddress = changeAddress;
      _baseFee = baseFeeRaw;
    } else {
      _change = BigInt.zero;
      _changeAddress = null;
      _baseFee = baseFeeRaw + changeAmount;
    }

    final unsignedTransaction = _createUnsignedTransaction(
      utxos: _selectedUtxos,
      payments: payments,
    );

    return unsignedTransaction;
  }

  Transaction _createUnsignedTransaction({
    required List<Utxo> utxos,
    required Map<Address, Int64> payments,
  }) {
    final inputs = utxos.map((utxo) {
      final address = Address.decodeAddress(utxo.address);
      final spendType = spendTypeFor(address);
      return TxInput(
        address: address,
        previousOutpoint: utxo.outpoint,
        // A zeroed script of the signed script's exact length, so the
        // unsigned transaction already has the signed transaction's mass.
        signatureScript: Uint8List(spendType.signatureScriptSize),
        sequence: Int64.ZERO,
        sigOpCount: spendType.sigOpCount,
        utxoEntry: utxo.utxoEntry.copyWith(
          blockDaaScore: kUnacceptedDAASccore.toUnsignedBigInt(),
          isCoinbase: false,
        ),
      );
    });

    final outputs = payments.entries.map((e) {
      final scriptPublicKey = payToAddressScript(e.key);
      return TxOutput(
        value: e.value,
        scriptPublicKey: scriptPublicKey,
      );
    });

    final tx = Transaction(
      version: kMaxTransactionVersion,
      inputs: inputs.toList(),
      outputs: outputs.toList(),
      lockTime: Int64.ZERO,
      subnetworkId: kSubnetworkIdNative,
      gas: Int64.ZERO,
      payload: null,
    );
    return tx;
  }

  List<Utxo> _userSelectedUtxos({
    required List<Utxo> userSelectedUtxos,
    required BigInt spendAmountRaw,
    required List<Uint8List> outputScripts,
  }) {
    final selectedUtxos = List.of(userSelectedUtxos);
    final mass = computeMassFor(selectedUtxos, outputScripts);
    if (mass > kMaximumStandardTransactionMass.toInt()) {
      throw TransactionTooLargeException(selectedUtxos.length);
    }

    final totalValue = selectedUtxos.fold(
      BigInt.zero,
      (total, utxo) => total + utxo.utxoEntry.amount,
    );

    final baseFeeRaw = _baseFeeForMass(selectedUtxos.length, mass);
    final totalSpendRaw = spendAmountRaw + baseFeeRaw + priorityFee.raw;

    if (totalValue < totalSpendRaw) {
      throw Exception('Not enough funds');
    }

    return selectedUtxos;
  }

  List<Utxo> _selectUtxos({
    required BigInt spendAmount,
    required List<Uint8List> outputScripts,
  }) {
    final selectedUtxos = <Utxo>[];
    var totalValue = BigInt.zero;
    final massLimit = kMaximumStandardTransactionMass.toInt();
    var mass = computeMassFor(const [], outputScripts);

    for (final utxo in utxos) {
      // An ML-DSA input weighs about four to eight P2PK inputs, so the input count
      // alone can't bound the transaction; its mass does.
      mass += massCalculator.inputComputeMass(spendTypeForUtxo(utxo));
      if (mass > massLimit) {
        throw TransactionTooLargeException(selectedUtxos.length + 1);
      }
      selectedUtxos.add(utxo);
      totalValue += utxo.utxoEntry.amount;

      final baseFeeRaw = _baseFeeForMass(selectedUtxos.length, mass);
      final totalSpend = spendAmount + baseFeeRaw + priorityFee.raw;

      if (totalValue == totalSpend ||
          (totalValue >= totalSpend + kMinChangeTarget &&
              selectedUtxos.length > 1)) {
        break;
      }
    }

    final baseFeeRaw = _baseFeeForMass(selectedUtxos.length, mass);
    final totalSpend = spendAmount + baseFeeRaw + priorityFee.raw;

    if (totalValue < totalSpend) {
      throw Exception('Not enough funds');
    }

    return selectedUtxos;
  }

  BigInt _getChangeAmountRaw({
    required List<Utxo> selectedUtxos,
    required BigInt spendAmount,
    required BigInt baseFeeRaw,
  }) {
    var totalValue = BigInt.zero;

    for (final utxo in selectedUtxos) {
      totalValue += utxo.utxoEntry.amount;
    }

    final fee = baseFeeRaw + priorityFee.raw;
    final totalSpend = spendAmount + fee;

    return totalValue - totalSpend;
  }
}
