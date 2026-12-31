import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../pq/mldsa.dart';
import '../transaction/spend_type.dart';
import '../transaction/txscript.dart';
import '../types/address.dart';
import '../types/address_prefix.dart';
import '../utils.dart';
import 'wallet.dart';

/// The address forms a key at one derivation path can receive to. qdagwallet
/// offers the same set (address_type_flag.go: p2pk, p2pkh, p2sh,
/// and p2pkh and p2sh of mldsa44, mldsa65 and mldsa87) and scans all of them
/// for every index. Names and values are stored, so they must not change.
enum AddressForm {
  @JsonValue(0)
  p2pk,
  @JsonValue(1)
  p2pkh,
  @JsonValue(2)
  p2sh,
  @JsonValue(3)
  mldsa44P2pkh,
  @JsonValue(4)
  mldsa44P2sh,

  /// A multisig wallet's addresses: direct multisig of the cosigners'
  /// secp256k1 keys, and P2SH of their ML-DSA multisig scripts.
  @JsonValue(5)
  multisig,
  @JsonValue(6)
  mldsa44Multisig,

  @JsonValue(7)
  mldsa65P2pkh,
  @JsonValue(8)
  mldsa65P2sh,
  @JsonValue(9)
  mldsa65Multisig,
  @JsonValue(10)
  mldsa87P2pkh,
  @JsonValue(11)
  mldsa87P2sh,
  @JsonValue(12)
  mldsa87Multisig;

  /// The ML-DSA level of the form's key, null for the secp256k1 forms.
  MlDsaLevel? get mldsaLevel => switch (this) {
    p2pk || p2pkh || p2sh || multisig => null,
    mldsa44P2pkh || mldsa44P2sh || mldsa44Multisig => MlDsaLevel.mldsa44,
    mldsa65P2pkh || mldsa65P2sh || mldsa65Multisig => MlDsaLevel.mldsa65,
    mldsa87P2pkh || mldsa87P2sh || mldsa87Multisig => MlDsaLevel.mldsa87,
  };

  bool get isMLDSA => mldsaLevel != null;

  bool get isMultiSig => this == multisig || isMLDSAMultiSig;

  bool get isMLDSAMultiSig =>
      this == mldsa44Multisig ||
      this == mldsa65Multisig ||
      this == mldsa87Multisig;

  static AddressForm mldsaP2pkh(MlDsaLevel level) => switch (level) {
    MlDsaLevel.mldsa44 => mldsa44P2pkh,
    MlDsaLevel.mldsa65 => mldsa65P2pkh,
    MlDsaLevel.mldsa87 => mldsa87P2pkh,
  };

  static AddressForm mldsaP2sh(MlDsaLevel level) => switch (level) {
    MlDsaLevel.mldsa44 => mldsa44P2sh,
    MlDsaLevel.mldsa65 => mldsa65P2sh,
    MlDsaLevel.mldsa87 => mldsa87P2sh,
  };

  static AddressForm mldsaMultisig(MlDsaLevel level) => switch (level) {
    MlDsaLevel.mldsa44 => mldsa44Multisig,
    MlDsaLevel.mldsa65 => mldsa65Multisig,
    MlDsaLevel.mldsa87 => mldsa87Multisig,
  };

  static const secp256k1Forms = [p2pk, p2pkh, p2sh];

  /// Strongest first, the order they are offered in.
  static const mldsaForms = [
    mldsa87P2pkh,
    mldsa87P2sh,
    mldsa65P2pkh,
    mldsa65P2sh,
    mldsa44P2pkh,
    mldsa44P2sh,
  ];

  /// The form wallets receive to until the user picks another.
  static const defaultReceiveForm = mldsa87P2pkh;

  static AddressForm? tryParse(String? name) =>
      values.where((form) => form.name == name).firstOrNull;
}

SignatureScheme secp256k1SchemeFor(HdWalletType walletType) =>
    walletType == HdWalletType.ecdsa
    ? SignatureScheme.ecdsa
    : SignatureScheme.schnorr;

/// How a wallet of [walletType] spends an address of [form].
InputSpendType spendTypeFor(AddressForm form, HdWalletType walletType) {
  final scheme = secp256k1SchemeFor(walletType);
  return switch (form) {
    AddressForm.p2pk =>
      scheme == SignatureScheme.ecdsa
          ? InputSpendType.p2pkEcdsa
          : InputSpendType.p2pkSchnorr,
    AddressForm.p2pkh => InputSpendType.p2pkh(scheme),
    AddressForm.p2sh => InputSpendType.p2sh(scheme),
    AddressForm.mldsa44P2pkh => InputSpendType.p2pkhMldsa44,
    AddressForm.mldsa44P2sh => InputSpendType.p2shMldsa44,
    AddressForm.mldsa65P2pkh => InputSpendType.p2pkhMldsa65,
    AddressForm.mldsa65P2sh => InputSpendType.p2shMldsa65,
    AddressForm.mldsa87P2pkh => InputSpendType.p2pkhMldsa87,
    AddressForm.mldsa87P2sh => InputSpendType.p2shMldsa87,
    AddressForm.multisig ||
    AddressForm.mldsa44Multisig ||
    AddressForm.mldsa65Multisig ||
    AddressForm.mldsa87Multisig => throw ArgumentError(
      'Multisig coins are spent through partially signed transactions',
    ),
  };
}

/// The [form] address of a secp256k1 public key: 32 bytes (x-only, Schnorr)
/// or 33 bytes (compressed, ECDSA). Mirrors libqdagwallet keypair.go
/// p2pkAddress, p2pkhAddress and p2shP2PKHAddress.
Address secp256k1AddressFor(
  AddressForm form,
  Uint8List publicKey,
  AddressPrefix prefix,
) {
  final ecdsa = publicKey.length == kPublicKeySizeECDSA;
  final scheme = ecdsa ? SignatureScheme.ecdsa : SignatureScheme.schnorr;
  switch (form) {
    case AddressForm.p2pk:
      return ecdsa
          ? Address.pubKeyECDSA(prefix: prefix, publicKey: publicKey)
          : Address.publicKey(prefix: prefix, publicKey: publicKey);
    case AddressForm.p2pkh:
      final hash = blake2b256(publicKey);
      return ecdsa
          ? Address.pubKeyHashECDSA(prefix: prefix, hash: hash)
          : Address.pubKeyHash(prefix: prefix, hash: hash);
    case AddressForm.p2sh:
      final redeemScript = singleSigRedeemScript(publicKey, scheme);
      return Address.scriptHash(prefix: prefix, hash: blake2b256(redeemScript));
    default:
      throw ArgumentError('$form is not a single-sig secp256k1 address form');
  }
}

/// The [form] address of an ML-DSA public key hash of the form's level
/// (libqdagwallet MLDSAAddress, MLDSAScriptHashAddress).
Address mldsaAddressFor(
  AddressForm form,
  Uint8List publicKeyHash,
  AddressPrefix prefix,
) {
  final level = form.mldsaLevel;
  if (level == null || form.isMultiSig) {
    throw ArgumentError('$form is not a single-sig ML-DSA address form');
  }
  if (form == AddressForm.mldsaP2pkh(level)) {
    return Address.pubKeyHashMLDSA(
      prefix: prefix,
      level: level,
      hash: publicKeyHash,
    );
  }
  final redeemScript = payToPubKeyHashScript(
    publicKeyHash,
    mldsaCheckSigOp(level),
  );
  return Address.scriptHash(prefix: prefix, hash: blake2b256(redeemScript));
}
