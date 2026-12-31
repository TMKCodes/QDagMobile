import 'dart:typed_data';

import '../bip32/bip32.dart';
import '../network.dart';
import '../pq/mldsa.dart';
import '../pq/mldsa_derivation.dart';
import '../transaction/script_builder.dart';
import '../transaction/spend_type.dart';
import '../transaction/transaction_util.dart';
import '../transaction/txscript.dart';
import '../transaction/types.dart';
import '../types/address_prefix.dart';
import '../utils.dart';
import '../wallet_service/wallet.dart';
import 'multisig_scripts.dart';
import 'multisig_wallet.dart';
import 'pskt.dart';

/// Where a multisig wallet's coin sits: the key path below each cosigner's
/// extended public key, and for ML-DSA multisig the redeem script, which
/// the signers can't rebuild from extended public keys.
class MultiSigCoin {
  final String derivationPath;
  final Uint8List? redeemScript;

  const MultiSigCoin({required this.derivationPath, this.redeemScript});

  /// The level of an ML-DSA multisig coin, null for a secp256k1 one.
  MlDsaLevel? get mldsaLevel {
    final script = redeemScript;
    if (script == null) return null;
    final level = script.length > 37 ? mldsaLevelOfOp(script[37]) : null;
    if (level == null) {
      throw ArgumentError('Not an ML-DSA multisig redeem script');
    }
    return level;
  }
}

/// How a coin of [wallet] at [coin] is spent, for sizing the input.
MultiSigSpend multiSigSpendFor(MultiSigWallet wallet, MultiSigCoin coin) =>
    MultiSigSpend(
      scheme: switch (coin.mldsaLevel) {
        final level? => SignatureScheme.mldsa(level),
        null => wallet.ecdsa ? SignatureScheme.ecdsa : SignatureScheme.schnorr,
      },
      minimumSignatures: wallet.minimumSignatures,
      keyCount: wallet.cosignerCount,
    );

class MultiSigException implements Exception {
  final String message;
  const MultiSigException(this.message);

  @override
  String toString() => message;
}

/// The unsigned partially signed transaction of [tx], a transaction the
/// app's transaction builder made from [wallet]'s coins, as libqdagwallet
/// createUnsignedTransaction makes it: the outpoints and outputs, and for
/// each input its previous output, key path and an empty signature slot per
/// cosigner, named by the cosigner's key at that path.
PartiallySignedTransaction createUnsignedPskt({
  required Transaction tx,
  required MultiSigWalletView wallet,
  required MultiSigCoin Function(TxInput input) coinOf,
}) {
  final inputs = <PartiallySignedInput>[];
  for (final input in tx.inputs) {
    final coin = coinOf(input);
    inputs.add(PartiallySignedInput(
      redeemScript: coin.redeemScript,
      prevOutput: PsktOutput(
        value: input.utxoEntry.amount.toInt64(),
        scriptPublicKey: input.utxoEntry.scriptPublicKey.scriptPublicKey,
        scriptVersion: input.utxoEntry.scriptPublicKey.version,
      ),
      minimumSignatures: wallet.minimumSignatures,
      pairs: [
        for (final key in wallet.derivedExtendedPublicKeys(coin.derivationPath))
          PubKeySignaturePair(extendedPublicKey: key),
      ],
      derivationPath: coin.derivationPath,
    ));
  }
  return PartiallySignedTransaction(
    tx: PsktTransaction(
      version: tx.version,
      inputs: [
        for (final input in tx.inputs)
          PsktInput(
            transactionId: hexToBytes(input.previousOutpoint.transactionId),
            index: input.previousOutpoint.index,
            sequence: input.sequence,
          ),
      ],
      outputs: [
        for (final output in tx.outputs)
          PsktOutput(
            value: output.value,
            scriptPublicKey: output.scriptPublicKey.scriptPublicKey,
            scriptVersion: output.scriptPublicKey.version,
          ),
      ],
      lockTime: tx.lockTime,
      subnetworkId: tx.subnetworkId,
      gas: tx.gas,
      payload: tx.payload,
    ),
    inputs: inputs,
  );
}

/// [pskt] as the app's transaction type, spending its previous outputs.
Transaction psktToTransaction(
  PartiallySignedTransaction pskt, {
  required AddressPrefix prefix,
}) {
  final inputs = <TxInput>[];
  for (final (i, input) in pskt.tx.inputs.indexed) {
    final prevOutput = pskt.inputs[i].prevOutput;
    final scriptPublicKey = ScriptPublicKey(
      scriptPublicKey: prevOutput.scriptPublicKey,
      version: prevOutput.scriptVersion,
    );
    final address = extractScriptPublicKeyAddress(scriptPublicKey, prefix);
    if (address == null) {
      throw MultiSigException('Input $i spends an unsupported script');
    }
    inputs.add(TxInput(
      address: address,
      previousOutpoint: Outpoint(
        transactionId: input.transactionId.hex,
        index: input.index,
      ),
      signatureScript: input.signatureScript,
      sequence: input.sequence,
      sigOpCount: input.sigOpCount,
      utxoEntry: UtxoEntry(
        amount: prevOutput.value.toUnsignedBigInt(),
        scriptPublicKey: scriptPublicKey,
        blockDaaScore: BigInt.zero,
        isCoinbase: false,
      ),
    ));
  }
  return Transaction(
    version: pskt.tx.version,
    inputs: inputs,
    outputs: [
      for (final output in pskt.tx.outputs)
        TxOutput(
          value: output.value,
          scriptPublicKey: ScriptPublicKey(
            scriptPublicKey: output.scriptPublicKey,
            version: output.scriptVersion,
          ),
        ),
    ],
    lockTime: pskt.tx.lockTime,
    subnetworkId: pskt.tx.subnetworkId,
    gas: pskt.tx.gas,
    payload: pskt.tx.payload.isEmpty ? null : pskt.tx.payload,
  );
}

List<int> _pathComponents(String path) {
  final parts = path.split('/');
  if (parts.isEmpty || parts.first != 'm') {
    throw MultiSigException('Invalid derivation path $path');
  }
  return [
    for (final part in parts.skip(1))
      int.tryParse(part) ??
          (throw MultiSigException('Invalid derivation path $path')),
  ];
}

/// Signs every input of [pskt] this mnemonic is a cosigner of, in its own
/// slot, as libqdagwallet Sign does, and returns how many slots it signed.
///
/// Like libqdagwallet it first sets every input's SigOpCount to its number of
/// signers, which the sighash commits to. It checks that each input's
/// previous output really is locked by the keys (or ML-DSA redeem script)
/// the input names before signing, and verifies every signature it makes.
int signPskt(
  PartiallySignedTransaction pskt, {
  required Uint8List bip39Seed,
  required QdagNetwork network,
}) {
  if (pskt.isFullySigned) {
    return 0;
  }
  for (final (i, input) in pskt.inputs.indexed) {
    pskt.tx.inputs[i].sigOpCount = input.pairs.length;
  }
  final prefix = addressPrefixForNetwork(network);
  final tx = psktToTransaction(pskt, prefix: prefix);
  final reused = SighashReusedValues();
  final networkType = networkTypeForNetwork(network);
  final multiSigRoot = BIP32
      .fromSeed(bip39Seed, networkType)
      .derivePath(kMultiSigDerivationPath);

  var signed = 0;
  for (final (i, input) in pskt.inputs.indexed) {
    final schnorrSighash = calculateSignatureHashSchnorr(
      tx: tx,
      inputIndex: i,
      hashType: SigHashType.sigHashAll,
      sighashReusedValues: reused,
    );
    final redeemScript = input.redeemScript;
    if (redeemScript != null) {
      signed +=
          _signMLDSAInput(input, i, redeemScript, bip39Seed, schnorrSighash);
      continue;
    }

    final script = parseMultiSigScript(input.prevOutput.scriptPublicKey);
    if (script == null) {
      throw MultiSigException('Input $i is not a multisig coin');
    }
    // The previous output must be the multisig of exactly the keys the
    // input names, in order, or a signer could be misled about what it signs.
    final namedKeys = [
      for (final pair in input.pairs)
        BIP32.fromBase58(pair.extendedPublicKey, networkType).publicKey,
    ];
    final expected = multiSigScript(
      [for (final key in namedKeys) script.ecdsa ? key : key.sublist(1)],
      input.minimumSignatures,
      ecdsa: script.ecdsa,
    );
    if (!bytesEqual(expected, input.prevOutput.scriptPublicKey)) {
      throw MultiSigException(
          'Input $i: its signers do not match the coin it spends');
    }

    final key = _pathComponents(input.derivationPath)
        .fold<BIP32>(multiSigRoot, (k, index) => k.derive(index));
    final publicKeyString = key.neutered().toBase58();
    for (final pair in input.pairs) {
      if (pair.extendedPublicKey != publicKeyString) continue;
      final sighash = script.ecdsa
          ? sighashForScheme(SignatureScheme.ecdsa, schnorrSighash)
          : schnorrSighash;
      final Uint8List signature;
      if (script.ecdsa) {
        signature = signEcdsa(hash: sighash, privateKey: key.privateKey!);
        if (!verifyEcdsa(
            hash: sighash, publicKey: key.publicKey, signature: signature)) {
          throw StateError('ECDSA signature failed to verify');
        }
      } else {
        signature = signSchnorr(hash: sighash, privateKey: key.privateKey!);
        if (!verifySchnorr(
          publicKey: key.publicKey.sublist(1).hex,
          hash: sighash.hex,
          signature: signature.hex,
        )) {
          throw StateError('Schnorr signature failed to verify');
        }
      }
      pair.signature =
          Uint8List.fromList([...signature, SigHashType.sigHashAll.raw]);
      signed++;
    }
  }
  if (signed == 0) {
    throw const MultiSigException(
        'This wallet is not a signer of this transaction');
  }
  return signed;
}

int _signMLDSAInput(
  PartiallySignedInput input,
  int i,
  Uint8List redeemScript,
  Uint8List bip39Seed,
  Uint8List schnorrSighash,
) {
  // The redeem script travels with the transaction, so check the output
  // commits to it before trusting its key hashes (libqdagwallet sign.go).
  if (!bytesEqual(payToScriptHashScript(blake2b256(redeemScript)),
      input.prevOutput.scriptPublicKey)) {
    throw MultiSigException(
        'Input $i: the redeem script does not match the coin it spends');
  }
  final info = parseMLDSAMultiSigRedeemScript(redeemScript);
  if (info == null) {
    throw MultiSigException('Input $i is not an ML-DSA multisig coin');
  }
  if (info.publicKeyHashes.length != input.pairs.length) {
    throw MultiSigException(
        'Input $i: the redeem script and the signers do not match');
  }
  final path = _pathComponents(input.derivationPath);
  if (path.length != 2) {
    throw MultiSigException(
        'Input $i: unexpected path ${input.derivationPath}');
  }
  final keyPair = mldsaKeyPair(info.level, bip39Seed,
      typeIndex: path[0], index: path[1], multisig: true);
  try {
    final hash = blake2b256(keyPair.publicKey);
    for (final (slot, slotHash) in info.publicKeyHashes.indexed) {
      if (!bytesEqual(slotHash, hash)) continue;
      final sighash = sighashForScheme(
          SignatureScheme.mldsa(info.level), schnorrSighash);
      final signature = keyPair.sign(sighash);
      if (!keyPair.verify(sighash, signature)) {
        throw StateError('${info.level.label} signature failed to verify');
      }
      input.pairs[slot].signature = Uint8List.fromList([
        ...signature,
        SigHashType.sigHashAll.raw,
        ...keyPair.publicKey,
      ]);
      return 1;
    }
    return 0;
  } finally {
    keyPair.wipe();
  }
}

/// Adds the signatures in [other], another cosigner's copy of the same
/// transaction, to [pskt]'s empty slots. Returns how many it added.
int mergePskt(
  PartiallySignedTransaction pskt,
  PartiallySignedTransaction other,
) {
  if (pskt.unsignedKey != other.unsignedKey) {
    throw const MultiSigException('These are different transactions');
  }
  var added = 0;
  for (final (i, input) in pskt.inputs.indexed) {
    for (final (slot, pair) in input.pairs.indexed) {
      final theirs = other.inputs[i].pairs[slot].signature;
      if (pair.signature == null && theirs != null) {
        pair.signature = theirs;
        added++;
      }
    }
    pskt.tx.inputs[i].sigOpCount = input.pairs.length;
  }
  return added;
}

/// The signed transaction of a fully signed [pskt], as libqdagwallet
/// ExtractTransaction builds it: a direct multisig input pushes its
/// signatures in key order, an ML-DSA multisig input its signers' `<sig>
/// <pubkey> OP_1` and the redeem script. Each takes the first m signatures:
/// more would leave items on the stack, and for ML-DSA add 3.7 to 7.2 KB
/// each.
Transaction extractTransaction(
  PartiallySignedTransaction pskt, {
  required AddressPrefix prefix,
}) {
  if (!pskt.isFullySigned) {
    throw const MultiSigException('The transaction is missing signatures');
  }
  final tx = psktToTransaction(pskt, prefix: prefix);
  final inputs = <TxInput>[];
  for (final (i, input) in pskt.inputs.indexed) {
    final signers = input.pairs
        .where((pair) => pair.signature != null)
        .take(input.minimumSignatures)
        .toSet();
    final Uint8List signatureScript;
    final redeemScript = input.redeemScript;
    if (redeemScript != null) {
      final level = parseMLDSAMultiSigRedeemScript(redeemScript)?.level;
      if (level == null) {
        throw MultiSigException('Input $i is not an ML-DSA multisig coin');
      }
      final signatureLength = level.signatureSize + 1;
      final signatures = <Uint8List?>[];
      final publicKeys = <Uint8List?>[];
      for (final pair in input.pairs) {
        final data = pair.signature;
        if (!signers.contains(pair) || data == null) {
          signatures.add(null);
          publicKeys.add(null);
          continue;
        }
        if (data.length != signatureLength + level.publicKeySize) {
          throw MultiSigException(
              'Input $i: an ${level.label} signature has the wrong size');
        }
        signatures.add(data.sublist(0, signatureLength));
        publicKeys.add(data.sublist(signatureLength));
      }
      signatureScript =
          mldsaMultiSigSignatureScript(redeemScript, signatures, publicKeys);
    } else {
      final builder = ScriptBuilder();
      for (final pair in input.pairs) {
        if (signers.contains(pair)) builder.addData(pair.signature!);
      }
      signatureScript = builder.script();
    }
    inputs.add(tx.inputs[i].copyWith(
      signatureScript: signatureScript,
      sigOpCount: input.pairs.length,
    ));
  }
  return tx.copyWith(inputs: inputs);
}
