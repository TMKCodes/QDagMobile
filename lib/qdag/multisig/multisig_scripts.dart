import 'dart:typed_data';

import '../pq/mldsa.dart';
import '../transaction/script_builder.dart';
import '../types/address.dart';
import '../utils.dart';

/// Consensus limits, QDAG txscript: MaxPubKeysPerMultiSig, and for ML-DSA
/// multisig MaxMLDSAMultiSigKeys (the redeem script must fit one 520-byte
/// push). Every key can sign: 11 ML-DSA-87 signers take 79985 bytes of a
/// signature script limited to 80000.
const kMaxPublicKeysPerMultiSig = 20;
const kMaxMLDSAMultiSigKeys = 11;

void _checkMultiSig(int minimumSignatures, int keyCount, int maxKeys) {
  if (keyCount < 1 || keyCount > maxKeys) {
    throw ArgumentError('A multisig takes 1 to $maxKeys keys, got $keyCount');
  }
  if (minimumSignatures < 1 || minimumSignatures > keyCount) {
    throw ArgumentError(
      'A multisig of $keyCount keys can require 1 to $keyCount signatures, '
      'not $minimumSignatures',
    );
  }
}

/// The m-of-n multisig script of a direct multisig address, libqdagwallet
/// transaction.go multiSigRedeemScript: `<m> <key>... <n> OP_CHECKMULTISIG`,
/// or OP_CHECKMULTISIGECDSA. [publicKeys] are 32-byte Schnorr or 33-byte ECDSA
/// keys in the cosigners' sorted extended public key order.
Uint8List multiSigScript(
  List<Uint8List> publicKeys,
  int minimumSignatures, {
  required bool ecdsa,
}) {
  _checkMultiSig(
      minimumSignatures, publicKeys.length, kMaxPublicKeysPerMultiSig);
  final keySize = ecdsa ? kPublicKeySizeECDSA : kPublicKeyLength;
  final builder = ScriptBuilder()..addInt(minimumSignatures);
  for (final key in publicKeys) {
    if (key.length != keySize) {
      throw ArgumentError('Expected $keySize-byte keys, got ${key.length}');
    }
    builder.addData(key);
  }
  return (builder
        ..addInt(publicKeys.length)
        ..addOp(ecdsa ? kOpCheckMultiSigECDSA : kOpCheckMultiSig))
      .script();
}

/// A parsed direct multisig script.
typedef MultiSigScriptInfo = ({
  int minimumSignatures,
  List<Uint8List> publicKeys,
  bool ecdsa,
});

/// Parses a script [multiSigScript] builds, or returns null for any other.
MultiSigScriptInfo? parseMultiSigScript(Uint8List script) {
  var pos = 0;
  int? readSmallInt() {
    if (pos >= script.length) return null;
    final op = script[pos];
    if (op >= kOp1 && op <= kOp16) {
      pos++;
      return op - kOp1 + 1;
    }
    // 17 to 20 are pushed as one data byte.
    if (op == 1 && pos + 1 < script.length && script[pos + 1] > 16) {
      final value = script[pos + 1];
      pos += 2;
      return value < 0x80 ? value : null;
    }
    return null;
  }

  final m = readSmallInt();
  if (m == null) return null;
  final keys = <Uint8List>[];
  while (pos < script.length &&
      (script[pos] == kPublicKeyLength || script[pos] == kPublicKeySizeECDSA)) {
    final size = script[pos];
    if (pos + 1 + size > script.length) return null;
    keys.add(Uint8List.fromList(script.sublist(pos + 1, pos + 1 + size)));
    pos += 1 + size;
  }
  final n = readSmallInt();
  if (n == null || pos != script.length - 1) return null;
  final op = script[pos];
  if (op != kOpCheckMultiSig && op != kOpCheckMultiSigECDSA) return null;
  final ecdsa = op == kOpCheckMultiSigECDSA;
  final keySize = ecdsa ? kPublicKeySizeECDSA : kPublicKeyLength;
  if (n != keys.length ||
      keys.any((key) => key.length != keySize) ||
      m < 1 ||
      m > n ||
      n > kMaxPublicKeysPerMultiSig) {
    return null;
  }
  return (minimumSignatures: m, publicKeys: keys, ecdsa: ecdsa);
}

/// The m-of-n multisig redeem script of an ML-DSA [level] over BLAKE2b-256 public key
/// hashes in the cosigners' sorted extended public key order, QDAG txscript
/// MultiSigMLDSARedeemScript. For each key, with the opcode of the level:
///
///     OP_IF OP_DUP OP_BLAKE2B <hash> OP_EQUALVERIFY OP_CHECKSIGMLDSA44
///     OP_ELSE OP_0 OP_ENDIF OP_TOALTSTACK
///
/// then `OP_FROMALTSTACK (OP_FROMALTSTACK OP_ADD)*(n-1) <m>
/// OP_GREATERTHANOREQUAL`. Its outputs are P2SH of this script.
Uint8List mldsaMultiSigRedeemScript(
  MlDsaLevel level,
  List<Uint8List> publicKeyHashes,
  int minimumSignatures,
) {
  if (publicKeyHashes.length < 2) {
    throw ArgumentError('An ML-DSA multisig needs at least 2 keys');
  }
  _checkMultiSig(
      minimumSignatures, publicKeyHashes.length, kMaxMLDSAMultiSigKeys);
  final builder = ScriptBuilder();
  for (final hash in publicKeyHashes) {
    if (hash.length != kAddressHashSize) {
      throw ArgumentError('Expected 32-byte key hashes');
    }
    builder
      ..addOps([kOpIf, kOpDup, kOpBlake2b])
      ..addData(hash)
      ..addOps([
        kOpEqualVerify,
        mldsaCheckSigOp(level),
        kOpElse,
        kOp0,
        kOpEndIf,
      ])
      ..addOp(kOpToAltStack);
  }
  builder.addOp(kOpFromAltStack);
  for (var i = 1; i < publicKeyHashes.length; i++) {
    builder.addOps([kOpFromAltStack, kOpAdd]);
  }
  return (builder
        ..addInt(minimumSignatures)
        ..addOp(kOpGreaterThanOrEqual))
      .script();
}

/// The size of one key's block in an ML-DSA multisig redeem script.
const _kMLDSAKeyBlockSize = 42;

/// The size of an n-key ML-DSA multisig redeem script: n key blocks,
/// OP_FROMALTSTACK, n-1 (OP_FROMALTSTACK OP_ADD), `<m>` and the comparison.
int mldsaMultiSigRedeemScriptSize(int keyCount) => 44 * keyCount + 1;

/// The level, key hashes and required signatures of a script
/// [mldsaMultiSigRedeemScript] builds, or null for any other.
({MlDsaLevel level, int minimumSignatures, List<Uint8List> publicKeyHashes})?
    parseMLDSAMultiSigRedeemScript(Uint8List script) {
  if ((script.length - 1) % 44 != 0) return null;
  final n = (script.length - 1) ~/ 44;
  if (n < 2 || n > kMaxMLDSAMultiSigKeys) return null;
  // The first key's opcode; the comparison below checks the others' too.
  final level = mldsaLevelOfOp(script[37]);
  if (level == null) return null;
  final hashes = <Uint8List>[];
  for (var i = 0; i < n; i++) {
    final block = i * _kMLDSAKeyBlockSize;
    hashes.add(Uint8List.fromList(script.sublist(block + 4, block + 36)));
  }
  final m = script[script.length - 2] - kOp1 + 1;
  if (m < 1 || m > n) return null;
  try {
    if (!bytesEqual(mldsaMultiSigRedeemScript(level, hashes, m), script)) {
      return null;
    }
  } on ArgumentError {
    return null;
  }
  return (level: level, minimumSignatures: m, publicKeyHashes: hashes);
}

/// The P2SH signature script spending an ML-DSA multisig, QDAG txscript
/// MultiSigMLDSASignatureScript. [signatures] (each with its sighash type
/// byte) and [publicKeys] are in the redeem script's key order, null for keys
/// that don't sign. Keys are pushed in reverse so the first ends up on top.
Uint8List mldsaMultiSigSignatureScript(
  Uint8List redeemScript,
  List<Uint8List?> signatures,
  List<Uint8List?> publicKeys,
) {
  final info = parseMLDSAMultiSigRedeemScript(redeemScript);
  if (info == null) {
    throw ArgumentError('Not an ML-DSA multisig redeem script');
  }
  final n = info.publicKeyHashes.length;
  if (signatures.length != n || publicKeys.length != n) {
    throw ArgumentError('Expected $n signatures and public keys');
  }
  final signed = signatures.whereType<Uint8List>().length;
  if (signed < info.minimumSignatures) {
    throw StateError('Missing ${info.minimumSignatures - signed} signatures');
  }
  final builder = ScriptBuilder();
  for (var i = n - 1; i >= 0; i--) {
    final signature = signatures[i];
    if (signature == null) {
      builder.addOp(kOp0);
      continue;
    }
    builder
      ..addFullData(signature)
      ..addFullData(publicKeys[i]!)
      ..addOp(kOp1);
  }
  return (builder..addData(redeemScript)).script();
}
