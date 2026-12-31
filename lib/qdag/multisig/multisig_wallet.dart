import 'dart:convert';
import 'dart:typed_data';

import '../bip32/bip32.dart';
import '../network.dart';
import '../pq/mldsa.dart';
import '../transaction/txscript.dart';
import '../types/address.dart';
import '../types/address_prefix.dart';
import '../utils.dart';
import '../wallet_service/wallet.dart';
import 'multisig_scripts.dart';

/// The derivation path of a wallet's multisig cosigner key, libqdagwallet
/// bip39.go defaultPath(isMultisig): purpose 45 instead of single-sig's 44,
/// so one mnemonic's multisig and single-sig keys never meet.
const kMultiSigDerivationPath = "m/45'/111111'/0'";

/// This mnemonic's multisig cosigner key, its extended public key at
/// [kMultiSigDerivationPath] (libqdagwallet MasterPublicKeyFromMnemonic with
/// isMultisig).
String multiSigExtendedPublicKeyFromSeed(
  Uint8List bip39Seed, {
  required NetworkType networkType,
}) =>
    BIP32.fromSeed(bip39Seed, networkType)
        .derivePath(kMultiSigDerivationPath)
        .neutered()
        .toBase58();

/// The path of a cosigner's secp256k1 multisig key below its extended public
/// key: each cosigner has its own address space (qdagwallet daemon
/// walletAddressPath).
String multiSigDerivationPath({
  required int cosigner,
  required int keychain,
  required int index,
}) =>
    'm/$cosigner/$keychain/$index';

/// ML-DSA multisig addresses share one address space across cosigners,
/// at "m/<keychain>/<index>" of each cosigner's ML-DSA keys.
String mldsaMultiSigDerivationPath({
  required int keychain,
  required int index,
}) =>
    'm/$keychain/$index';

/// A cosigner's public key hashes of one ML-DSA level by key chain and index,
/// as qdagwallet export-mldsa<level>-keys shares them. They can't be derived from an
/// extended public key.
class MLDSACosignerPool {
  final List<Uint8List> external;
  final List<Uint8List> internal;

  const MLDSACosignerPool({required this.external, required this.internal});

  static const empty = MLDSACosignerPool(external: [], internal: []);

  Uint8List? hashAt({required int keychain, required int index}) {
    final hashes = keychain == 0 ? external : internal;
    return index < hashes.length ? hashes[index] : null;
  }

  /// Whether both pools hold the same hash wherever both have one
  /// (qdagwallet keys agreesWith).
  bool agreesWith(MLDSACosignerPool other) {
    bool agree(List<Uint8List> a, List<Uint8List> b) {
      final n = a.length < b.length ? a.length : b.length;
      for (var i = 0; i < n; i++) {
        if (!bytesEqual(a[i], b[i])) return false;
      }
      return true;
    }

    return agree(external, other.external) && agree(internal, other.internal);
  }

  /// This pool with each key chain replaced by [other]'s where that is longer,
  /// so neither chain ever shrinks; this pool itself when none is.
  MLDSACosignerPool mergedWith(MLDSACosignerPool other) {
    final longerExternal = other.external.length > external.length;
    final longerInternal = other.internal.length > internal.length;
    if (!longerExternal && !longerInternal) return this;
    return MLDSACosignerPool(
      external: longerExternal ? other.external : external,
      internal: longerInternal ? other.internal : internal,
    );
  }

  Map<String, dynamic> toJson() => {
        'externalPublicKeyHashes': external.map((h) => h.hex).toList(),
        'internalPublicKeyHashes': internal.map((h) => h.hex).toList(),
      };

  factory MLDSACosignerPool.fromJson(Map<String, dynamic> json) {
    List<Uint8List> decode(Object? hashes) => [
          for (final hash in (hashes as List? ?? const []).cast<String>())
            _checkedHash(hexToBytes(hash)),
        ];
    return MLDSACosignerPool(
      external: decode(json['externalPublicKeyHashes']),
      internal: decode(json['internalPublicKeyHashes']),
    );
  }

  static Uint8List _checkedHash(Uint8List hash) {
    if (hash.length != kAddressHashSize) {
      throw FormatException('ML-DSA key hashes are 32 bytes');
    }
    return hash;
  }
}

String _networkName(QdagNetwork network) => switch (network) {
      QdagNetwork.mainnet => kQdagNetworkMainnet,
      QdagNetwork.testnet => kQdagNetworkTestnet,
      QdagNetwork.devnet => kQdagNetworkDevnet,
      QdagNetwork.simnet => kQdagNetworkSimnet,
    };

/// The field of a cosigner key file that holds the keys of [level]. A file
/// holds one level only, and "cosigners" is ML-DSA-44, so that versions that
/// know no other level cannot take the keys for ML-DSA-44 ones (qdagwallet
/// keys/mldsa_exchange.go).
String _cosignersField(MlDsaLevel level) => switch (level) {
      MlDsaLevel.mldsa44 => 'cosigners',
      MlDsaLevel.mldsa65 => 'mldsa65Cosigners',
      MlDsaLevel.mldsa87 => 'mldsa87Cosigners',
    };

/// The cosigner key file of [wallet]'s [level] keys on [network], as qdagwallet
/// export-mldsa<level>-keys writes it: every pool the wallet holds, keyed by the
/// cosigner's extended public key in that network's form. It holds only key
/// hashes, but a wrong hash for a cosigner creates addresses that cosigner
/// can't sign for, so it should travel like the extended public keys do.
String exportMLDSACosignerKeys(
  MlDsaLevel level,
  MultiSigWallet wallet,
  QdagNetwork network,
) {
  final pools = wallet.poolsOf(level);
  if (pools.isEmpty) {
    throw FormatException('This wallet holds no ${level.label} keys yet');
  }
  return const JsonEncoder.withIndent('  ').convert({
    'network': _networkName(network),
    _cosignersField(level): {
      for (final e in pools.entries)
        convertHdPublicKey(e.key, network): e.value.toJson(),
    },
  });
}

/// [wallet] with the key pools of a qdagwallet ML-DSA cosigner key file
/// added, as qdagwallet import-mldsa<level>-keys adds them: the file must be for
/// [network] and hold the keys of one level and only this wallet's cosigners,
/// and a pool must agree with what the wallet already has, of which the longer
/// chains are kept. The file tells its level.
({MultiSigWallet wallet, MlDsaLevel level, int added}) importMLDSACosignerKeys(
  MultiSigWallet wallet,
  String fileContents,
  QdagNetwork network,
) {
  const notAKeyFile = FormatException('This is not an ML-DSA cosigner key file');
  final Object? decoded;
  try {
    decoded = jsonDecode(fileContents);
  } on FormatException {
    throw notAKeyFile;
  }
  if (decoded is! Map) throw notAKeyFile;
  final levels = [
    for (final level in MlDsaLevel.values)
      if (decoded[_cosignersField(level)] case final Map cosigners
          when cosigners.isNotEmpty)
        level,
  ];
  if (levels.isEmpty) throw notAKeyFile;
  if (levels.length > 1) {
    throw const FormatException(
        'The file holds the keys of more than one ML-DSA level');
  }
  final level = levels.single;
  if (decoded['network'] != _networkName(network)) {
    throw FormatException(
        'The file holds keys for ${decoded['network']}, not '
        '${_networkName(network)}');
  }
  final held = wallet.poolsOf(level);
  final pools = <String, MLDSACosignerPool>{};
  for (final e in (decoded[_cosignersField(level)] as Map).entries) {
    final String key;
    try {
      key = convertHdPublicKey(e.key as String, QdagNetwork.mainnet);
    } catch (_) {
      throw FormatException('${e.key} is not an extended public key');
    }
    if (!wallet.extendedPublicKeys.contains(key)) {
      throw FormatException('${e.key} is not a cosigner of this wallet');
    }
    final pool =
        MLDSACosignerPool.fromJson((e.value as Map).cast<String, dynamic>());
    final existing = held[key];
    if (existing != null && !existing.agreesWith(pool)) {
      throw FormatException(
          'The file\'s ${level.label} keys for ${e.key} differ from the ones this '
          'wallet already has');
    }
    pools[key] = pool;
  }
  final merged = Map.of(held);
  var added = 0;
  for (final e in pools.entries) {
    final existing = merged[e.key];
    final pool = existing?.mergedWith(e.value) ?? e.value;
    if (identical(pool, existing)) continue;
    merged[e.key] = pool;
    added++;
  }
  return (
    wallet: wallet.copyWith(
      mldsaPools: {...wallet.mldsaPools, level: merged},
    ),
    level: level,
    added: added,
  );
}

/// An m-of-n qdagwallet multisig wallet as one cosigner sees it.
///
/// [extendedPublicKeys] are every cosigner's multisig extended public key,
/// this wallet's own included, in their mainnet ("kpub") form. qdagwallet
/// orders cosigners by the network's own key strings, so [forNetwork] sorts
/// them per network.
class MultiSigWallet {
  final List<String> extendedPublicKeys;
  final int minimumSignatures;
  final bool ecdsa;

  /// Each cosigner's key hashes of each ML-DSA level, by mainnet extended
  /// public key.
  final Map<MlDsaLevel, Map<String, MLDSACosignerPool>> mldsaPools;

  MultiSigWallet({
    required List<String> extendedPublicKeys,
    required this.minimumSignatures,
    required this.ecdsa,
    this.mldsaPools = const {},
  }) : extendedPublicKeys = [
          for (final key in extendedPublicKeys)
            convertHdPublicKey(key, QdagNetwork.mainnet),
        ] {
    final n = this.extendedPublicKeys.length;
    if (this.extendedPublicKeys.toSet().length != n) {
      throw ArgumentError('Each cosigner key can appear only once');
    }
    if (n < 2 || n > kMaxPublicKeysPerMultiSig) {
      throw ArgumentError(
          'A multisig wallet has 2 to $kMaxPublicKeysPerMultiSig cosigners');
    }
    if (minimumSignatures < 1 || minimumSignatures > n) {
      throw ArgumentError('It can require 1 to $n signatures');
    }
  }

  int get cosignerCount => extendedPublicKeys.length;

  Map<String, MLDSACosignerPool> poolsOf(MlDsaLevel level) =>
      mldsaPools[level] ?? const {};

  /// Whether the wallet can have ML-DSA multisig addresses at all.
  bool get supportsMLDSA => cosignerCount <= kMaxMLDSAMultiSigKeys;

  MultiSigWalletView forNetwork(QdagNetwork network) =>
      MultiSigWalletView._(this, network);

  MultiSigWallet copyWith({
    Map<MlDsaLevel, Map<String, MLDSACosignerPool>>? mldsaPools,
  }) =>
      MultiSigWallet(
        extendedPublicKeys: extendedPublicKeys,
        minimumSignatures: minimumSignatures,
        ecdsa: ecdsa,
        mldsaPools: mldsaPools ?? this.mldsaPools,
      );

  Map<String, dynamic> toJson() => {
        'extendedPublicKeys': extendedPublicKeys,
        'minimumSignatures': minimumSignatures,
        'ecdsa': ecdsa,
        for (final level in MlDsaLevel.values)
          _poolsField(level): {
            for (final e in poolsOf(level).entries) e.key: e.value.toJson(),
          },
      };

  static String _poolsField(MlDsaLevel level) => 'mldsa${level.number}Pools';

  factory MultiSigWallet.fromJson(Map<String, dynamic> json) => MultiSigWallet(
        extendedPublicKeys:
            (json['extendedPublicKeys'] as List).cast<String>().toList(),
        minimumSignatures: json['minimumSignatures'] as int,
        ecdsa: json['ecdsa'] as bool? ?? false,
        mldsaPools: {
          for (final level in MlDsaLevel.values)
            level: {
              for (final e
                  in ((json[_poolsField(level)] as Map?) ?? const {}).entries)
                e.key as String: MLDSACosignerPool.fromJson(
                    (e.value as Map).cast<String, dynamic>()),
            },
        },
      );
}

/// A multisig wallet's keys and addresses on one network.
class MultiSigWalletView {
  final MultiSigWallet wallet;
  final QdagNetwork network;

  /// The cosigners' extended public keys in this network's form, sorted:
  /// the order of the keys in every script and of every input's signers.
  final List<String> sortedExtendedPublicKeys;

  // Mainnet key of each sorted position, to find ML-DSA pools.
  final List<String> _mainnetKeys;
  final List<BIP32> _keys;
  final _derived = <String, List<BIP32>>{};

  MultiSigWalletView._(this.wallet, this.network)
      : sortedExtendedPublicKeys = _sorted(wallet, network),
        _mainnetKeys = [],
        _keys = [] {
    final networkType = networkTypeForNetwork(network);
    for (final key in sortedExtendedPublicKeys) {
      _mainnetKeys.add(convertHdPublicKey(key, QdagNetwork.mainnet));
      _keys.add(BIP32.fromBase58(key, networkType));
    }
  }

  static List<String> _sorted(MultiSigWallet wallet, QdagNetwork network) =>
      [
        for (final key in wallet.extendedPublicKeys)
          convertHdPublicKey(key, network),
      ]..sort();

  AddressPrefix get prefix => addressPrefixForNetwork(network);

  int get minimumSignatures => wallet.minimumSignatures;
  bool get ecdsa => wallet.ecdsa;

  /// The position of [extendedPublicKey] (any network's form) among the
  /// sorted cosigners: its cosigner index (libqdagwallet cosignerIndex).
  int cosignerIndexOf(String extendedPublicKey) {
    final index = sortedExtendedPublicKeys
        .indexOf(convertHdPublicKey(extendedPublicKey, network));
    if (index < 0) {
      throw ArgumentError('$extendedPublicKey is not a cosigner');
    }
    return index;
  }

  /// Every cosigner's key at [path] ("m/c/k/i"), in sorted order.
  List<BIP32> _derivedKeys(String path) => _derived.putIfAbsent(path, () {
        final components = path.split('/').skip(1).map(int.parse).toList();
        return [
          for (final key in _keys)
            components.fold<BIP32>(key, (k, index) => k.derive(index)),
        ];
      });

  /// The extended public keys an input spending [path] names its signers by,
  /// libqdagwallet createUnsignedTransaction.
  List<String> derivedExtendedPublicKeys(String path) =>
      [for (final key in _derivedKeys(path)) key.toBase58()];

  List<Uint8List> _publicKeys(String path) => [
        for (final key in _derivedKeys(path))
          ecdsa ? key.publicKey : key.publicKey.sublist(1),
      ];

  /// The multisig script of the address at [path].
  Uint8List multiSigScriptAt(String path) =>
      multiSigScript(_publicKeys(path), minimumSignatures, ecdsa: ecdsa);

  /// The direct multisig address of [cosigner]'s address space at
  /// ([keychain], [index]).
  Address addressAt({
    required int cosigner,
    required int keychain,
    required int index,
  }) =>
      Address.multiSig(
        prefix: prefix,
        script: multiSigScriptAt(multiSigDerivationPath(
          cosigner: cosigner,
          keychain: keychain,
          index: index,
        )),
      );

  /// The multisig redeem script of an ML-DSA [level] at ([keychain], [index]), or null
  /// while a cosigner's key hashes there haven't been imported, or when the
  /// wallet is too large for ML-DSA multisig.
  Uint8List? mldsaRedeemScriptAt(
    MlDsaLevel level, {
    required int keychain,
    required int index,
  }) {
    if (!wallet.supportsMLDSA) return null;
    final pools = wallet.poolsOf(level);
    final hashes = <Uint8List>[];
    for (final key in _mainnetKeys) {
      final hash = pools[key]?.hashAt(keychain: keychain, index: index);
      if (hash == null) return null;
      hashes.add(hash);
    }
    return mldsaMultiSigRedeemScript(level, hashes, minimumSignatures);
  }

  /// The ML-DSA multisig (P2SH) address of [level] at ([keychain], [index]), or null
  /// as for [mldsaRedeemScriptAt].
  Address? mldsaAddressAt(
    MlDsaLevel level, {
    required int keychain,
    required int index,
  }) {
    final redeemScript =
        mldsaRedeemScriptAt(level, keychain: keychain, index: index);
    if (redeemScript == null) return null;
    return Address.scriptHash(prefix: prefix, hash: blake2b256(redeemScript));
  }

  /// Whether [scriptPublicKey] pays the script at a cosigner [path].
  bool locksTo(Uint8List scriptPublicKey, String path) =>
      bytesEqual(scriptPublicKey, multiSigScriptAt(path));

  Uint8List p2shScriptOf(Uint8List redeemScript) =>
      payToScriptHashScript(blake2b256(redeemScript));
}
