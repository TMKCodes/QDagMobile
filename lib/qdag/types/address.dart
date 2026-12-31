import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../bech32/bech32.dart' as bech32;
import '../bech32/exceptions.dart';
import '../pq/mldsa.dart';
import '../utils.dart';
import '../multisig/multisig_scripts.dart';
import 'address_prefix.dart';

part 'address.freezed.dart';

// Address versions, as in QDAG util/address.go.
const kAddressIdPubKey = 0x00;
const kAddressIdPubKeyECDSA = 0x01;
const kAddressIdPubKeyHash = 0x02;
const kAddressIdPubKeyHashECDSA = 0x03;
const kAddressIdPubKeyHashMLDSA44 = 0x04;
const kAddressIdPubKeyHashMLDSA65 = 0x05;
const kAddressIdPubKeyHashMLDSA87 = 0x06;
const kAddressIdScriptHash = 0x08;
// A direct multisig address carries its whole multisig script (qdagwallet's
// multisig wallets, libqdagwallet keypair.go Address).
const kAddressIdMultiSig = 0x09;

const kPublicKeyLength = 32;
const kPublicKeySizeECDSA = 33;
const kAddressHashSize = 32;

int _mldsaVersion(MlDsaLevel level) => switch (level) {
      MlDsaLevel.mldsa44 => kAddressIdPubKeyHashMLDSA44,
      MlDsaLevel.mldsa65 => kAddressIdPubKeyHashMLDSA65,
      MlDsaLevel.mldsa87 => kAddressIdPubKeyHashMLDSA87,
    };

/// A short technical name for an address version, for confirmation screens.
String addressVersionName(int version) => switch (version) {
      kAddressIdPubKey => 'P2PK',
      kAddressIdPubKeyECDSA => 'P2PK (ECDSA)',
      kAddressIdPubKeyHash => 'P2PKH',
      kAddressIdPubKeyHashECDSA => 'P2PKH (ECDSA)',
      kAddressIdPubKeyHashMLDSA44 => 'P2PKH (ML-DSA-44, quantum-safe)',
      kAddressIdPubKeyHashMLDSA65 => 'P2PKH (ML-DSA-65, quantum-safe)',
      kAddressIdPubKeyHashMLDSA87 => 'P2PKH (ML-DSA-87, quantum-safe)',
      kAddressIdScriptHash => 'P2SH',
      kAddressIdMultiSig => 'Multisig',
      _ => 'Unknown',
    };

class UnknownAddressTypeException implements Exception {
  final int type;

  UnknownAddressTypeException(this.type);

  @override
  String toString() => 'UnknownAddressType: $type';
}

class InvalidAddressException implements Exception {
  final String message;

  InvalidAddressException(this.message);

  @override
  String toString() => 'InvalidAddress: $message';
}

@freezed
sealed class Address with _$Address {
  Address._();

  /// Pay-to-pubkey, Schnorr (0x00): a 32-byte x-only public key.
  @Assert('publicKey.length == kPublicKeyLength')
  factory Address.publicKey({
    required AddressPrefix prefix,
    required Uint8List publicKey,
  }) = _AddressPublicKey;

  /// Pay-to-pubkey, ECDSA (0x01): a 33-byte compressed public key.
  @Assert('publicKey.length == kPublicKeySizeECDSA')
  factory Address.pubKeyECDSA({
    required AddressPrefix prefix,
    required Uint8List publicKey,
  }) = _AddressPubKeyECDSA;

  /// Pay-to-pubkey-hash, Schnorr (0x02): BLAKE2b-256 of the 32-byte public key.
  @Assert('hash.length == kAddressHashSize')
  factory Address.pubKeyHash({
    required AddressPrefix prefix,
    required Uint8List hash,
  }) = _AddressPubKeyHash;

  /// Pay-to-pubkey-hash, ECDSA (0x03): BLAKE2b-256 of the 33-byte public key.
  @Assert('hash.length == kAddressHashSize')
  factory Address.pubKeyHashECDSA({
    required AddressPrefix prefix,
    required Uint8List hash,
  }) = _AddressPubKeyHashECDSA;

  /// Pay-to-pubkey-hash, ML-DSA-44 (0x04), ML-DSA-65 (0x05) or ML-DSA-87
  /// (0x06): BLAKE2b-256 of the public key. There is no pay-to-pubkey form for
  /// ML-DSA.
  @Assert('hash.length == kAddressHashSize')
  factory Address.pubKeyHashMLDSA({
    required AddressPrefix prefix,
    required MlDsaLevel level,
    required Uint8List hash,
  }) = _AddressPubKeyHashMLDSA;

  /// Pay-to-script-hash (0x08): BLAKE2b-256 of the redeem script.
  @Assert('hash.length == kAddressHashSize')
  factory Address.scriptHash({
    required AddressPrefix prefix,
    required Uint8List hash,
  }) = _AddressScriptHash;

  /// Direct multisig (0x09): the multisig script itself, which is also the
  /// script public key of its outputs.
  @Assert('script.isNotEmpty')
  factory Address.multiSig({
    required AddressPrefix prefix,
    required Uint8List script,
  }) = _AddressMultiSig;

  int get version => map(
        publicKey: (_) => kAddressIdPubKey,
        pubKeyECDSA: (_) => kAddressIdPubKeyECDSA,
        pubKeyHash: (_) => kAddressIdPubKeyHash,
        pubKeyHashECDSA: (_) => kAddressIdPubKeyHashECDSA,
        pubKeyHashMLDSA: (address) => _mldsaVersion(address.level),
        scriptHash: (_) => kAddressIdScriptHash,
        multiSig: (_) => kAddressIdMultiSig,
      );

  /// The level of an ML-DSA P2PKH address, null for any other. A P2SH address
  /// does not say what is behind it.
  MlDsaLevel? get mldsaLevel => mapOrNull(
        pubKeyHashMLDSA: (address) => address.level,
      );

  bool get isMultiSig => version == kAddressIdMultiSig;

  String encodeAddress() {
    final words = bech32.bytesToWords(
      ([version] + scriptAddress()).asUint8List(),
    );
    final data = bech32.Bech32(prefix.toString(), words);
    final address = bech32.bech32.encode(data, kMaxAddressLength);
    return address;
  }

  /// Direct multisig addresses hold their script, so they run far past
  /// bech32's usual 90 characters; QDAG sets no limit. 20 ECDSA keys, the
  /// most a multisig script takes, need about 1120.
  static const kMaxAddressLength = 2048;

  static Address decodeAddress(
    String address, [
    AddressPrefix expectedPrefix = AddressPrefix.unknown,
  ]) {
    final decoded = bech32.bech32.decode(address, kMaxAddressLength);
    final prefix = AddressPrefix.parseBech32Prefix(decoded.hrp);
    if (prefix == AddressPrefix.unknown) {
      throw InvalidAddressException('Unknown prefix ${decoded.hrp}');
    }

    if (expectedPrefix != AddressPrefix.unknown && expectedPrefix != prefix) {
      throw Exception('Invalid prefix');
    }

    final data = bech32.wordsToBytes(decoded.data.asUint8List());
    if (data.isEmpty) {
      throw InvalidAddressException('Empty payload');
    }
    final version = data.first;
    final payload = data.sublist(1);

    void checkLength(int length) {
      if (payload.length != length) {
        throw InvalidAddressException(
          'Version $version needs a $length-byte payload, got ${payload.length}',
        );
      }
    }

    switch (version) {
      case kAddressIdPubKey:
        checkLength(kPublicKeyLength);
        return Address.publicKey(prefix: prefix, publicKey: payload);
      case kAddressIdPubKeyECDSA:
        checkLength(kPublicKeySizeECDSA);
        return Address.pubKeyECDSA(prefix: prefix, publicKey: payload);
      case kAddressIdPubKeyHash:
        checkLength(kAddressHashSize);
        return Address.pubKeyHash(prefix: prefix, hash: payload);
      case kAddressIdPubKeyHashECDSA:
        checkLength(kAddressHashSize);
        return Address.pubKeyHashECDSA(prefix: prefix, hash: payload);
      case kAddressIdPubKeyHashMLDSA44:
        checkLength(kAddressHashSize);
        return Address.pubKeyHashMLDSA(
          prefix: prefix,
          level: MlDsaLevel.mldsa44,
          hash: payload,
        );
      case kAddressIdPubKeyHashMLDSA65:
        checkLength(kAddressHashSize);
        return Address.pubKeyHashMLDSA(
          prefix: prefix,
          level: MlDsaLevel.mldsa65,
          hash: payload,
        );
      case kAddressIdPubKeyHashMLDSA87:
        checkLength(kAddressHashSize);
        return Address.pubKeyHashMLDSA(
          prefix: prefix,
          level: MlDsaLevel.mldsa87,
          hash: payload,
        );
      case kAddressIdScriptHash:
        checkLength(kAddressHashSize);
        return Address.scriptHash(prefix: prefix, hash: payload);
      case kAddressIdMultiSig:
        // Paying anything but a well-formed multisig script would lock the
        // coins away.
        if (parseMultiSigScript(payload) == null) {
          throw InvalidAddressException('Not a multisig script');
        }
        return Address.multiSig(prefix: prefix, script: payload);
      default:
        throw UnknownAddressTypeException(version);
    }
  }

  Uint8List scriptAddress() {
    return when(
      publicKey: (_, publicKey) => Uint8List.fromList(publicKey),
      pubKeyECDSA: (_, publicKey) => Uint8List.fromList(publicKey),
      pubKeyHash: (_, hash) => Uint8List.fromList(hash),
      pubKeyHashECDSA: (_, hash) => Uint8List.fromList(hash),
      pubKeyHashMLDSA: (_, __, hash) => Uint8List.fromList(hash),
      scriptHash: (_, hash) => Uint8List.fromList(hash),
      multiSig: (_, script) => Uint8List.fromList(script),
    );
  }

  bool isForPrefix(AddressPrefix prefix) => this.prefix == prefix;

  @override
  String toString() => encoded;

  late final String encoded = encodeAddress();

  /// The address in [address], or null when it isn't one. Text copied from a
  /// page or scanned often ends in a line break, so whitespace around it is
  /// ignored.
  static Address? tryParse(
    String address, {
    required AddressPrefix expectedPrefix,
  }) {
    try {
      return decodeAddress(address.trim(), expectedPrefix);
    } catch (_) {
      return null;
    }
  }

  static bool isValid(String address, AddressPrefix expectedPrefix) =>
      Address.tryParse(address, expectedPrefix: expectedPrefix) != null;

  /// Reads an address the wallet saved for itself.
  factory Address.fromJson(String json) {
    try {
      return decodeAddress(json);
    } on InvalidChecksum {
      // Early web builds saved the wallet's own addresses with a wrong
      // checksum. Refusing them would leave the wallet unable to open.
      if (!const bool.fromEnvironment('dart.library.js_interop')) rethrow;
      return decodeAddress(_withNewChecksum(json));
    }
  }

  static String _withNewChecksum(String address) {
    final start = address.lastIndexOf(bech32.separator);
    final end = address.length - bech32.Bech32Validations.checksumLength;
    final words = [
      for (final c in address.substring(start + 1, end).split(''))
        bech32.charset.indexOf(c),
    ];
    return bech32.bech32.encode(
      bech32.Bech32(address.substring(0, start), words),
      kMaxAddressLength,
    );
  }

  String toJson() {
    return encoded;
  }
}
