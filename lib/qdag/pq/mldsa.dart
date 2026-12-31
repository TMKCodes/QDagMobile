import 'dart:typed_data';

import 'package:pqcrypto/pqcrypto.dart';

/// The ML-DSA (FIPS 204) parameter sets QDAG verifies, weakest first (QDAG
/// utils/mldsa). Each has its own opcode, signature hash domain, address
/// version and key seed domain.
enum MlDsaLevel implements Comparable<MlDsaLevel> {
  /// NIST security category 2.
  mldsa44(44, DilithiumParams.mlDsa44),

  /// NIST security category 3.
  mldsa65(65, DilithiumParams.mlDsa65),

  /// NIST security category 5.
  mldsa87(87, DilithiumParams.mlDsa87);

  /// The number in the name: 44, 65 or 87.
  final int number;
  final DilithiumParams params;

  const MlDsaLevel(this.number, this.params);

  /// Every level in the order the wallet offers and derives them.
  static const strongestFirst = [mldsa87, mldsa65, mldsa44];

  /// The FIPS 204 name, such as ML-DSA-65.
  String get label => 'ML-DSA-$number';

  int get publicKeySize => params.publicKeyBytes;
  int get secretKeySize => params.secretKeyBytes;

  /// Without the sighash type byte.
  int get signatureSize => params.signatureBytes;

  @override
  int compareTo(MlDsaLevel other) => index.compareTo(other.index);

  bool operator >(MlDsaLevel other) => index > other.index;
}

/// ML-DSA as QDAG uses it: key generation from a 32-byte seed (CIRCL
/// NewKeyFromSeed, i.e. ML-DSA.KeyGen_internal) and external, pure signing
/// with an empty context over the 32-byte sighash (CIRCL SignTo / Verify with
/// a nil context).
///
/// Backed by the pure Dart pqcrypto package. test/mldsa_test.dart pins every
/// level to CIRCL: key generation, deterministic signatures byte for byte, and
/// CIRCL verification of its hedged signatures via tools/qdag_harness.
class MlDsaSigner {
  MlDsaSigner._();

  static const seedSize = 32;

  static MlDsaKeyPair keyPairFromSeed(MlDsaLevel level, Uint8List seed) {
    if (seed.length != seedSize) {
      throw ArgumentError('${level.label} seeds are $seedSize bytes');
    }
    final (publicKey, secretKey) =
        MlDsa.generateKeyPairSeeded(level.params, seed);
    return MlDsaKeyPair(
      level: level,
      publicKey: publicKey,
      secretKey: secretKey,
    );
  }

  static bool verify(
    MlDsaLevel level,
    Uint8List publicKey,
    Uint8List message,
    Uint8List signature,
  ) =>
      MlDsa.verify(publicKey, message, signature, level.params);
}

class MlDsaKeyPair {
  final MlDsaLevel level;
  final Uint8List publicKey;
  final Uint8List secretKey;

  const MlDsaKeyPair({
    required this.level,
    required this.publicKey,
    required this.secretKey,
  });

  /// Hedged signing (a fresh random `rnd`), as QDAG's RawTxInSignatureMLDSA
  /// does. Signatures are therefore not reproducible, only verifiable.
  Uint8List sign(Uint8List message) =>
      MlDsa.sign(secretKey, message, level.params);

  /// Deterministic signing (`rnd = 0`), for test vectors only.
  Uint8List signDeterministic(Uint8List message) =>
      MlDsa.signDeterministic(secretKey, message, level.params);

  bool verify(Uint8List message, Uint8List signature) =>
      MlDsaSigner.verify(level, publicKey, message, signature);

  /// Best-effort: Dart gives no guarantee that no other copy exists.
  void wipe() => secretKey.fillRange(0, secretKey.length, 0);
}
