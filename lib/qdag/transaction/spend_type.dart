import 'dart:typed_data';

import '../pq/mldsa.dart';
import '../types/address.dart';
import '../utils.dart';
import 'script_builder.dart';
import 'txscript.dart';

/// The signature algorithm an input is spent with.
enum SignatureScheme {
  schnorr,
  ecdsa,
  mldsa44,
  mldsa65,
  mldsa87;

  static SignatureScheme mldsa(MlDsaLevel level) => switch (level) {
        MlDsaLevel.mldsa44 => mldsa44,
        MlDsaLevel.mldsa65 => mldsa65,
        MlDsaLevel.mldsa87 => mldsa87,
      };

  /// The ML-DSA level, null for the secp256k1 schemes.
  MlDsaLevel? get mldsaLevel => switch (this) {
        schnorr || ecdsa => null,
        mldsa44 => MlDsaLevel.mldsa44,
        mldsa65 => MlDsaLevel.mldsa65,
        mldsa87 => MlDsaLevel.mldsa87,
      };

  bool get isMLDSA => mldsaLevel != null;
}

// Signature sizes, without the sighash type byte.
const kSchnorrSignatureSize = 64;
const kEcdsaSignatureSize = 64;

// P2PKH scripts are OP_DUP OP_BLAKE2B <32> OP_EQUALVERIFY <checksig>, which a
// single-sig P2SH input carries as its redeem script.
const kPayToPubKeyHashScriptSize = 37;

extension SignatureSchemeSizes on SignatureScheme {
  int get signatureSize => switch (this) {
        SignatureScheme.schnorr => kSchnorrSignatureSize,
        SignatureScheme.ecdsa => kEcdsaSignatureSize,
        _ => mldsaLevel!.signatureSize,
      };

  int get publicKeySize => switch (this) {
        SignatureScheme.schnorr => kPublicKeyLength,
        SignatureScheme.ecdsa => kPublicKeySizeECDSA,
        _ => mldsaLevel!.publicKeySize,
      };

  int get checkSigOp => switch (this) {
        SignatureScheme.schnorr => kOpCheckSig,
        SignatureScheme.ecdsa => kOpCheckSigECDSA,
        _ => mldsaCheckSigOp(mldsaLevel!),
      };
}

/// What sizes an input before it is signed: its signature scheme, the exact
/// length of its signature script, and its SigOpCount.
abstract interface class InputSpendShape {
  SignatureScheme get scheme;
  int get sigOpCount;
  int get signatureScriptSize;
}

/// An m-of-n multisig input as qdagwallet extracts it
/// (libqdagwallet/transaction.go ExtractTransactionDeserialized).
///
/// A direct secp256k1 multisig input pushes m signatures; an ML-DSA
/// multisig input (P2SH) pushes `<sig> <pubkey> OP_1` per signer, OP_0 per
/// other key, and the redeem script. Either way SigOpCount is n, as
/// libqdagwallet sets it before signing.
class MultiSigSpend implements InputSpendShape {
  @override
  final SignatureScheme scheme;
  final int minimumSignatures;
  final int keyCount;

  const MultiSigSpend({
    required this.scheme,
    required this.minimumSignatures,
    required this.keyCount,
  });

  @override
  int get sigOpCount => keyCount;

  @override
  int get signatureScriptSize {
    if (!scheme.isMLDSA) {
      return minimumSignatures *
          ScriptBuilder.pushSize(scheme.signatureSize + 1);
    }
    final signer = ScriptBuilder.pushSize(scheme.signatureSize + 1) +
        ScriptBuilder.pushSize(scheme.publicKeySize) +
        1;
    final redeemScriptSize = 44 * keyCount + 1;
    return minimumSignatures * signer +
        (keyCount - minimumSignatures) +
        ScriptBuilder.pushSize(redeemScriptSize);
  }
}

/// How a wallet UTXO is locked, which decides its sighash, signature script
/// and mass. These are the single-sig forms qdagwallet spends
/// (libqdagwallet/transaction.go ExtractTransactionDeserialized).
enum InputSpendType implements InputSpendShape {
  /// `<sig>`
  p2pkSchnorr(SignatureScheme.schnorr, pushesPublicKey: false, isP2sh: false),
  p2pkEcdsa(SignatureScheme.ecdsa, pushesPublicKey: false, isP2sh: false),

  /// `<sig> <pubkey>`
  p2pkhSchnorr(SignatureScheme.schnorr, pushesPublicKey: true, isP2sh: false),
  p2pkhEcdsa(SignatureScheme.ecdsa, pushesPublicKey: true, isP2sh: false),
  p2pkhMldsa44(SignatureScheme.mldsa44, pushesPublicKey: true, isP2sh: false),
  p2pkhMldsa65(SignatureScheme.mldsa65, pushesPublicKey: true, isP2sh: false),
  p2pkhMldsa87(SignatureScheme.mldsa87, pushesPublicKey: true, isP2sh: false),

  /// `<sig> <pubkey> <redeem script>`, where the redeem script is the P2PKH
  /// script of the same key.
  p2shSchnorr(SignatureScheme.schnorr, pushesPublicKey: true, isP2sh: true),
  p2shEcdsa(SignatureScheme.ecdsa, pushesPublicKey: true, isP2sh: true),
  p2shMldsa44(SignatureScheme.mldsa44, pushesPublicKey: true, isP2sh: true),
  p2shMldsa65(SignatureScheme.mldsa65, pushesPublicKey: true, isP2sh: true),
  p2shMldsa87(SignatureScheme.mldsa87, pushesPublicKey: true, isP2sh: true);

  @override
  final SignatureScheme scheme;
  final bool pushesPublicKey;
  final bool isP2sh;

  const InputSpendType(
    this.scheme, {
    required this.pushesPublicKey,
    required this.isP2sh,
  });

  /// Every single-sig input type executes exactly one signature check,
  /// including P2SH, where consensus counts the redeem script's.
  @override
  int get sigOpCount => 1;

  /// The exact length of the signature script: the signature and sighash
  /// type byte, then the public key and redeem script where the type needs
  /// them. ML-DSA signatures are fixed-size, so this is exact for every
  /// type.
  @override
  int get signatureScriptSize =>
      ScriptBuilder.pushSize(scheme.signatureSize + 1) +
      (pushesPublicKey ? ScriptBuilder.pushSize(scheme.publicKeySize) : 0) +
      (isP2sh ? ScriptBuilder.pushSize(kPayToPubKeyHashScriptSize) : 0);

  static InputSpendType p2pkh(SignatureScheme scheme) => switch (scheme) {
        SignatureScheme.schnorr => p2pkhSchnorr,
        SignatureScheme.ecdsa => p2pkhEcdsa,
        SignatureScheme.mldsa44 => p2pkhMldsa44,
        SignatureScheme.mldsa65 => p2pkhMldsa65,
        SignatureScheme.mldsa87 => p2pkhMldsa87,
      };

  static InputSpendType p2sh(SignatureScheme scheme) => switch (scheme) {
        SignatureScheme.schnorr => p2shSchnorr,
        SignatureScheme.ecdsa => p2shEcdsa,
        SignatureScheme.mldsa44 => p2shMldsa44,
        SignatureScheme.mldsa65 => p2shMldsa65,
        SignatureScheme.mldsa87 => p2shMldsa87,
      };

  /// The spend type of an address whose type fully determines it. P2SH
  /// addresses hide their redeem script, so they return null and the wallet
  /// that owns them has to say.
  static InputSpendType? forAddress(Address address) =>
      switch (address.version) {
        kAddressIdPubKey => p2pkSchnorr,
        kAddressIdPubKeyECDSA => p2pkEcdsa,
        kAddressIdPubKeyHash => p2pkhSchnorr,
        kAddressIdPubKeyHashECDSA => p2pkhEcdsa,
        kAddressIdPubKeyHashMLDSA44 => p2pkhMldsa44,
        kAddressIdPubKeyHashMLDSA65 => p2pkhMldsa65,
        kAddressIdPubKeyHashMLDSA87 => p2pkhMldsa87,
        _ => null,
      };
}

/// The redeem script of a single-sig P2SH address: the P2PKH script of the
/// key (libqdagwallet keypair.go p2shP2PKHAddress, mldsa.go
/// MLDSASingleSigRedeemScript).
Uint8List singleSigRedeemScript(
  Uint8List publicKey,
  SignatureScheme scheme,
) =>
    payToPubKeyHashScript(blake2b256(publicKey), scheme.checkSigOp);

/// The script public key an input of [type] spending [publicKey]'s coins
/// must be locked by. Signing checks it against the UTXO, as libqdagwallet's
/// sign.go checks a P2SH redeem script against the output it spends, so a
/// wrong key, form or redeem script fails before anything is broadcast.
Uint8List lockingScriptFor(InputSpendType type, Uint8List publicKey) {
  if (type.isP2sh) {
    final redeemScript = singleSigRedeemScript(publicKey, type.scheme);
    return payToScriptHashScript(blake2b256(redeemScript));
  }
  if (type.pushesPublicKey) {
    return payToPubKeyHashScript(blake2b256(publicKey), type.scheme.checkSigOp);
  }
  return type.scheme == SignatureScheme.ecdsa
      ? payToPubKeyScriptECDSA(publicKey)
      : payToPubKeyScript(publicKey);
}

/// Builds the signature script of an input of [type].
///
/// [signature] includes the sighash type byte. The ML-DSA signature and
/// public key exceed the 520-byte element limit, so they are pushed with
/// AddFullData as QDAG does; consensus exempts exactly those sizes.
Uint8List buildSignatureScript({
  required InputSpendType type,
  required Uint8List signature,
  required Uint8List publicKey,
}) {
  if (signature.length != type.scheme.signatureSize + 1) {
    throw ArgumentError(
      '${type.name} needs a ${type.scheme.signatureSize + 1}-byte signature',
    );
  }
  if (type.pushesPublicKey && publicKey.length != type.scheme.publicKeySize) {
    throw ArgumentError(
      '${type.name} needs a ${type.scheme.publicKeySize}-byte public key',
    );
  }
  final builder = ScriptBuilder();
  if (type.scheme.isMLDSA) {
    builder
      ..addFullData(signature)
      ..addFullData(publicKey);
  } else {
    builder.addData(signature);
    if (type.pushesPublicKey) {
      builder.addData(publicKey);
    }
  }
  if (type.isP2sh) {
    builder.addData(singleSigRedeemScript(publicKey, type.scheme));
  }
  final script = builder.script();
  assert(script.length == type.signatureScriptSize);
  return script;
}
