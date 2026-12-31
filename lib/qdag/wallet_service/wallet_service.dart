import 'dart:async';

import '../qdag_client.dart';
import '../transaction.dart';
import '../transaction/mass_calculator.dart';
import '../transaction/txscript.dart';
import '../types.dart';
import '../utils.dart';
import 'send_tx.dart';
import 'signer_base.dart';

class WalletService {
  final SignerBase signer;
  final QdagClient client;

  /// Called with each transaction the node took.
  final void Function(Transaction tx)? onSubmitted;

  const WalletService({
    required this.signer,
    required this.client,
    this.onSubmitted,
  });

  InputSpendShape spendTypeForAddress(Address address) {
    final type = signer.spendTypeForAddress(address);
    if (type == null) {
      throw Exception('Address $address is not in this wallet');
    }
    return type;
  }

  TransactionBuilder transactionBuilder({
    required List<Utxo> utxos,
    BigInt? feePerInput,
    Amount? priorityFee,
  }) => TransactionBuilder(
    utxos: utxos,
    spendTypeFor: spendTypeForAddress,
    mldsaChangeAddress: signer.mldsaChangeAddress,
    feePerInput: feePerInput,
    priorityFee: priorityFee,
  );

  SendTx createSendTx({
    required Address toAddress,
    required Amount amount,
    required List<Utxo> spendableUtxos,
    List<Utxo>? selectedUtxos,
    required BigInt feePerInput,
    Amount? priorityFee,
    required Address changeAddress,
    String? note,
  }) {
    final txBuilder = transactionBuilder(
      utxos: spendableUtxos,
      feePerInput: feePerInput,
      priorityFee: priorityFee,
    );
    final tx = txBuilder.createUnsignedTransaction(
      toAddress: toAddress,
      amountRaw: amount.raw,
      changeAddress: changeAddress,
      preselectedUtxos: selectedUtxos,
    );

    final mass = MassCalculator.defaultCalculator.calcTxOverallMass(tx: tx);

    return SendTx(
      uri: QdagUri(address: toAddress, amount: amount),
      tx: tx,
      utxos: txBuilder.selectedUtxos,
      amount: amount,
      change: txBuilder.change,
      changeAddress: txBuilder.changeAddress,
      baseFee: txBuilder.baseFee,
      priorityFee: txBuilder.priorityFee,
      note: note,
      mass: mass,
    );
  }

  /// The UTXOs one transaction to [toAddress] can spend within the standard
  /// mass limit, taken in order. It allows for a change output as large as
  /// the payment's, as the transaction builder's own check does.
  List<Utxo> utxosWithinMassLimit(List<Utxo> utxos, Address toAddress) {
    final script = payToAddressScriptBytes(toAddress);
    return transactionBuilder(
      utxos: utxos,
    ).takeWithinMassLimit(utxos, [script, script]);
  }

  /// The base fee of spending all of [utxos] to [toAddress], with change as
  /// large as the payment's output.
  BigInt baseFeeFor(List<Utxo> utxos, Address toAddress) {
    final script = payToAddressScriptBytes(toAddress);
    return transactionBuilder(utxos: utxos).baseFeeFor(utxos, [script, script]);
  }

  /// Where merging [utxos] sends them: [address], unless it would protect some
  /// of them less than now. Then it is a change address of the highest ML-DSA
  /// level among them. qdagwallet leaves such coins out instead, but here the
  /// user doesn't choose the address, and a send can need the coins merged.
  Address compoundAddressFor(List<Utxo> utxos, Address address) =>
      transactionBuilder(utxos: utxos).changeAddressFor(utxos, address);

  /// Splits [utxos] into consecutive chunks that each fit one compound
  /// transaction to [compoundAddress].
  List<List<Utxo>> compoundChunks(List<Utxo> utxos, Address compoundAddress) {
    final chunks = <List<Utxo>>[];
    var rest = utxos;
    while (rest.isNotEmpty) {
      final chunk = utxosWithinMassLimit(rest, compoundAddress);
      if (chunk.isEmpty) {
        throw TransactionTooLargeException(1);
      }
      chunks.add(chunk);
      rest = rest.sublist(chunk.length);
    }
    return chunks;
  }

  /// The wallet's secp256k1 UTXOs in chunks that each fit one transaction to
  /// [quantumSafeAddress], one of the wallet's own ML-DSA addresses.
  ///
  /// P2PK coins already show their public key on-chain and P2PKH and P2SH
  /// coins show it when spent; moving them behind an ML-DSA key takes
  /// them out of reach of an attacker who can break secp256k1. Coins behind an
  /// ML-DSA key of any level stay where they are.
  List<List<Utxo>> quantumSafeSweepChunks(
    List<Utxo> utxos,
    Address quantumSafeAddress,
  ) {
    if (!spendTypeForAddress(quantumSafeAddress).scheme.isMLDSA) {
      throw ArgumentError('$quantumSafeAddress is not an ML-DSA address');
    }
    final secp256k1Utxos = utxos
        .where(
          (utxo) => !spendTypeForAddress(
            Address.decodeAddress(utxo.address),
          ).scheme.isMLDSA,
        )
        .toList();
    return compoundChunks(secp256k1Utxos, quantumSafeAddress);
  }

  SendTx createCompoundTx({
    required Address compoundAddress,
    required List<Utxo> spendableUtxos,
    required BigInt feePerInput,
    Amount? priorityFee,
  }) {
    compoundAddress = compoundAddressFor(spendableUtxos, compoundAddress);
    final selectedUtxos = utxosWithinMassLimit(spendableUtxos, compoundAddress);
    final script = payToAddressScriptBytes(compoundAddress);
    final baseFee = transactionBuilder(
      utxos: selectedUtxos,
      feePerInput: feePerInput,
    ).baseFeeFor(selectedUtxos, [script, script]);
    final fee = baseFee + (priorityFee?.raw ?? BigInt.zero);
    final selectedTotal = selectedUtxos.fold<BigInt>(
      BigInt.zero,
      (sum, utxo) => sum + utxo.utxoEntry.amount,
    );
    final amountRaw = selectedTotal - fee;

    return createSendTx(
      toAddress: compoundAddress,
      amount: Amount.raw(amountRaw),
      spendableUtxos: spendableUtxos,
      selectedUtxos: selectedUtxos,
      feePerInput: feePerInput,
      priorityFee: priorityFee,
      changeAddress: compoundAddress,
    );
  }

  Future<String> sendTransaction(Transaction tx, {bool rbf = false}) async {
    final signedTx = await signTransaction(tx);
    return submitTransaction(signedTx, rbf: rbf);
  }

  /// Submits [signedTx] to the node and returns its id.
  ///
  /// When the node's answer is lost, to a timeout or a dropped connection,
  /// the transaction may still have been accepted. It is then looked up in
  /// the mempool, and submitted once more, before the send counts as failed.
  Future<String> submitTransaction(
    Transaction signedTx, {
    bool rbf = false,
  }) async {
    final txId = await _submitTransaction(signedTx, rbf: rbf);
    onSubmitted?.call(signedTx);
    return txId;
  }

  Future<String> _submitTransaction(
    Transaction signedTx, {
    required bool rbf,
  }) async {
    final rpcTx = signedTx.toRpc();
    Future<String> submit() async {
      if (rbf) {
        final result = await client.submitTransactionReplacement(rpcTx);
        return result.transactionId;
      }
      return client.submitTransaction(rpcTx);
    }

    try {
      return await submit();
    } on RpcException {
      rethrow;
    } catch (_) {
      final txId = transactionId(signedTx);
      if (await _isInMempool(txId)) {
        return txId;
      }
      try {
        return await submit();
      } on RpcException catch (e) {
        if (e.message.contains('already in the mempool')) {
          return txId;
        }
      } catch (_) {}
      rethrow;
    }
  }

  Future<bool> _isInMempool(String txId) async {
    // The node answers with an error for a transaction it doesn't have.
    try {
      await client.getMempoolEntry(txId: txId);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<({String signature, String hash})> signPersonalMessage(
    String message, {
    required Address address,
  }) async {
    final canSign = await signer.canSignForAddress(address);
    if (!canSign) {
      throw Exception('Cannot sign for address $address');
    }

    final hash = hashPersonalMessage(message);
    final signature = await signer.sign(hash, address);
    return (signature: signature.hex, hash: hash.hex);
  }

  /// Signs every input of [tx] and returns the signed transaction.
  ///
  /// Each input is signed for its own type: the Schnorr, ECDSA or ML-DSA
  /// sighash, and a signature script of `<sig>`, `<sig> <pubkey>` or
  /// `<sig> <pubkey> <redeem script>`. The sighash commits to every input's
  /// SigOpCount but to no signature script, so the order doesn't matter.
  Future<Transaction> signTransaction(Transaction tx) async {
    const hashType = SigHashType.sigHashAll;
    final reusedValues = SighashReusedValues();

    // Inputs of one address are signed together, so that merging many coins
    // of an address derives its key once and not once per coin.
    final indexesByAddress = <Address, List<int>>{};
    for (final (index, input) in tx.inputs.indexed) {
      indexesByAddress.putIfAbsent(input.address, () => []).add(index);
    }
    final signatures = <int, InputSignature>{};
    for (final MapEntry(key: address, value: indexes)
        in indexesByAddress.entries) {
      final signed = await signer.signInputs(
        schnorrSighashes: [
          for (final index in indexes)
            calculateSignatureHashSchnorr(
              tx: tx,
              inputIndex: index,
              hashType: hashType,
              sighashReusedValues: reusedValues,
            ),
        ],
        address: address,
      );
      if (signed.length != indexes.length) {
        throw StateError(
          '${signed.length} signatures for '
          '${indexes.length} inputs of $address',
        );
      }
      signatures.addAll(Map.fromIterables(indexes, signed));
    }

    final signedInputs = <TxInput>[];
    for (final (index, input) in tx.inputs.indexed) {
      final signed = signatures[index]!;

      final lockingScript = lockingScriptFor(signed.type, signed.publicKey);
      if (lockingScript.hex !=
          input.utxoEntry.scriptPublicKey.scriptPublicKey.hex) {
        throw Exception(
          'Input $index: the key for ${input.address} does not lock the '
          'output it spends',
        );
      }
      if (input.sigOpCount != signed.type.sigOpCount) {
        throw Exception('Input $index: wrong SigOpCount');
      }

      final signatureScript = buildSignatureScript(
        type: signed.type,
        signature: [...signed.signature, hashType.raw].asUint8List(),
        publicKey: signed.publicKey,
      );
      if (signatureScript.length != input.signatureScript.length) {
        // The fee and mass were computed for the placeholder's size.
        throw Exception('Input $index: signature script size changed');
      }
      signedInputs.add(input.copyWith(signatureScript: signatureScript));
    }

    return tx.copyWith(inputs: signedInputs);
  }
}
