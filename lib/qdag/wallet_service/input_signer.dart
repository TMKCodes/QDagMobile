import 'dart:typed_data';

import '../pq/mldsa_derivation.dart';
import '../transaction/spend_type.dart';
import '../transaction/transaction_util.dart';
import '../utils.dart';
import 'signer_base.dart';
import 'wallet.dart';

/// Signs inputs of a local HD wallet that share the key at (typeIndex, index),
/// one signature for each of [schnorrSighashes].
///
/// [bip39Seed] is the wallet's stored seed. secp256k1 keys come from it by
/// BIP32 at the wallet's derivation path, ML-DSA keys by the keyed BLAKE2b
/// derivation of libqdagwallet, re-derived for every call and never stored.
/// Every signature is verified before it is returned.
List<InputSignature> signWalletInputs({
  required Uint8List bip39Seed,
  required HdWalletType walletType,
  required InputSpendType type,
  required int typeIndex,
  required int index,
  required List<Uint8List> schnorrSighashes,
}) {
  List<InputSignature> signAll(
    Uint8List publicKey,
    Uint8List Function(Uint8List sighash) sign,
    bool Function(Uint8List sighash, Uint8List signature) verify,
  ) => [
    for (final schnorrSighash in schnorrSighashes)
      () {
        final sighash = sighashForScheme(type.scheme, schnorrSighash);
        final signature = sign(sighash);
        if (!verify(sighash, signature)) {
          throw StateError('${type.scheme.name} signature failed to verify');
        }
        return InputSignature(
          type: type,
          signature: signature,
          publicKey: publicKey,
        );
      }(),
  ];

  switch (type.scheme) {
    case SignatureScheme.mldsa44:
    case SignatureScheme.mldsa65:
    case SignatureScheme.mldsa87:
      final level = type.scheme.mldsaLevel!;
      if (walletType == HdWalletType.legacy) {
        throw UnsupportedError('Legacy wallets have no ML-DSA keys');
      }
      final keyPair = mldsaKeyPair(
        level,
        bip39Seed,
        typeIndex: typeIndex,
        index: index,
      );
      try {
        return signAll(keyPair.publicKey, keyPair.sign, keyPair.verify);
      } finally {
        keyPair.wipe();
      }

    case SignatureScheme.schnorr:
      if (walletType == HdWalletType.ecdsa) {
        throw ArgumentError('An ECDSA wallet cannot spend ${type.name}');
      }
      final keyPair = HdWallet.forSeed(
        bip39Seed,
        type: walletType,
      ).deriveKeyPair(typeIndex: typeIndex, index: index);
      return signAll(
        keyPair.publicKey,
        (sighash) => signSchnorr(hash: sighash, privateKey: keyPair.privateKey),
        (sighash, signature) => verifySchnorr(
          publicKey: keyPair.publicKey.hex,
          hash: sighash.hex,
          signature: signature.hex,
        ),
      );

    case SignatureScheme.ecdsa:
      if (walletType != HdWalletType.ecdsa) {
        throw ArgumentError('A Schnorr wallet cannot spend ${type.name}');
      }
      final keyPair = HdWallet.forSeed(
        bip39Seed,
        type: walletType,
      ).deriveKeyPair(typeIndex: typeIndex, index: index);
      return signAll(
        keyPair.publicKey,
        (sighash) => signEcdsa(hash: sighash, privateKey: keyPair.privateKey),
        (sighash, signature) => verifyEcdsa(
          hash: sighash,
          publicKey: keyPair.publicKey,
          signature: signature,
        ),
      );
  }
}
