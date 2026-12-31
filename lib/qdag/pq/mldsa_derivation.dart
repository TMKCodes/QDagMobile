import 'dart:typed_data';

import '../utils.dart';
import 'mldsa.dart';

/// The string that separates the key seeds of one ML-DSA level from every
/// other use of the BIP39 seed (QDAG libqdagwallet/mldsa.go mldsaDomain). It
/// decides every key of every wallet and must never change.
String mldsaKeySeedDomain(MlDsaLevel level, {bool multisig = false}) =>
    'QuantumDAGMLDSA${level.number}${multisig ? 'MultiSig' : ''}KeySeed';

/// "m/<keychain>/<index>", the path qdagwallet derives ML-DSA keys at
/// (MLDSADerivationPath). Keychain 0 is receive, 1 is change.
String mldsaDerivationPath({required int typeIndex, required int index}) =>
    'm/$typeIndex/$index';

/// The 32-byte key seed of [level] for [path]:
/// `BLAKE2b-256(key = bip39Seed, domain || 0x00 || path)`.
///
/// [bip39Seed] is the wallet's stored 64-byte BIP39 seed - the same seed its
/// secp256k1 keys come from. Wallets without a BIP39 passphrase therefore get
/// qdagwallet's keys exactly. The derivation never passes through secp256k1,
/// so breaking a secp256k1 public key reveals nothing about these keys.
Uint8List mldsaKeySeed(
  MlDsaLevel level,
  Uint8List bip39Seed,
  String path, {
  bool multisig = false,
}) {
  if (bip39Seed.length != 64) {
    throw ArgumentError('Expected a 64-byte BIP39 seed');
  }
  final data = Uint8List.fromList([
    ...stringToBytesUtf8(mldsaKeySeedDomain(level, multisig: multisig)),
    0,
    ...stringToBytesUtf8(path),
  ]);
  return blake2b256(data, key: bip39Seed);
}

/// [multisig] selects the wallet's multisig cosigner keys, which libqdagwallet
/// keeps apart from its single-sig keys.
MlDsaKeyPair mldsaKeyPair(
  MlDsaLevel level,
  Uint8List bip39Seed, {
  required int typeIndex,
  required int index,
  bool multisig = false,
}) {
  final seed = mldsaKeySeed(
    level,
    bip39Seed,
    mldsaDerivationPath(typeIndex: typeIndex, index: index),
    multisig: multisig,
  );
  try {
    return MlDsaSigner.keyPairFromSeed(level, seed);
  } finally {
    seed.fillRange(0, seed.length, 0);
  }
}

/// The BLAKE2b-256 hash of the public key of [level] at (typeIndex, index):
/// the payload of its P2PKH address (libqdagwallet MLDSAPublicKeyHashes).
Uint8List mldsaPublicKeyHash(
  MlDsaLevel level,
  Uint8List bip39Seed, {
  required int typeIndex,
  required int index,
  bool multisig = false,
}) {
  final keyPair = mldsaKeyPair(
    level,
    bip39Seed,
    typeIndex: typeIndex,
    index: index,
    multisig: multisig,
  );
  keyPair.wipe();
  return blake2b256(keyPair.publicKey);
}
