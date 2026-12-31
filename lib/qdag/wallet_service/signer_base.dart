import 'dart:typed_data';

import '../pq/mldsa.dart';
import '../transaction/spend_type.dart';
import '../types/address.dart';

/// A signature for one transaction input, with what its signature script
/// needs besides.
class InputSignature {
  final InputSpendType type;

  /// The signature, without the sighash type byte.
  final Uint8List signature;

  /// The key the signature verifies under: 32-byte Schnorr, 33-byte ECDSA or
  /// an ML-DSA key of the type's level.
  final Uint8List publicKey;

  const InputSignature({
    required this.type,
    required this.signature,
    required this.publicKey,
  });
}

abstract class SignerBase {
  Future<bool> canSignForAddress(Address address);

  /// Signs [data] with the Schnorr key behind [address] (personal messages).
  Future<Uint8List> sign(Uint8List data, Address address);

  /// How the wallet spends a UTXO at [address], or null when [address] is not
  /// the wallet's. It decides the input's size and mass before signing.
  InputSpendShape? spendTypeForAddress(Address address);

  /// The wallet's next change address of [level], or null when it has no key of
  /// that level there.
  Address? mldsaChangeAddress(MlDsaLevel level);

  /// Signs the inputs locked to [address], in the order of their Schnorr
  /// sighashes; the signer applies the domain step its scheme needs. The key
  /// is derived once for all of them.
  Future<List<InputSignature>> signInputs({
    required List<Uint8List> schnorrSighashes,
    required Address address,
  });
}
