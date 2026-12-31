import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/core_providers.dart';
import '../qdag/qdag.dart';
import '../settings/settings_providers.dart';
import '../settings/settings_repository.dart';
import '../wallet/wallet_types.dart';
import '../wallet_address/address_form_providers.dart';
import '../wallet_auth/wallet_auth_providers.dart';

extension MultiSigStorage on SettingsRepository {
  static String _walletKey(String wid) => hash('multiSigWallet#$wid');

  static String _foreignKey(String wid, String networkId) =>
      hash('multiSigForeignLastUsed#$wid#$networkId');

  /// A multisig wallet's cosigners and the ML-DSA key pools imported from
  /// them.
  MultiSigWallet? getMultiSigWallet(String wid) {
    final stored = box.tryGet<String>(_walletKey(wid));
    if (stored == null) return null;
    return MultiSigWallet.fromJson(
        (jsonDecode(stored) as Map).cast<String, dynamic>());
  }

  Future<void> setMultiSigWallet(String wid, MultiSigWallet wallet) =>
      box.set(_walletKey(wid), jsonEncode(wallet.toJson()));

  /// The last index each other cosigner has used on [networkId], per key
  /// chain, as seen from their coins.
  Map<int, List<int>> getForeignLastUsed(String wid, String networkId) {
    final stored = box.tryGet<String>(_foreignKey(wid, networkId));
    if (stored == null) return {};
    return {
      for (final e in (jsonDecode(stored) as Map).entries)
        int.parse(e.key as String): (e.value as List).cast<int>().toList(),
    };
  }

  Future<void> setForeignLastUsed(
    String wid,
    String networkId,
    Map<int, List<int>> lastUsed,
  ) =>
      box.set(
        _foreignKey(wid, networkId),
        jsonEncode({for (final e in lastUsed.entries) '${e.key}': e.value}),
      );
}

class MultiSigWalletNotifier extends StateNotifier<MultiSigWallet?> {
  final SettingsRepository repository;
  final WalletInfo wallet;

  MultiSigWalletNotifier({required this.repository, required this.wallet})
      : super(wallet.kind.isMultiSig
            ? repository.getMultiSigWallet(wallet.wid)
            : null);

  /// Adds the pools of an qdagwallet ML-DSA cosigner key file. [current]
  /// is the wallet with this cosigner's own pool, which the file must agree
  /// with too; only the other cosigners' pools are stored, since this
  /// wallet's own come from its seed. Returns the file's level and how many
  /// pools were added.
  Future<({MlDsaLevel level, int added})> importMLDSAKeys(
    MultiSigWallet current,
    String fileContents,
    QdagNetwork network,
  ) async {
    final result = importMLDSACosignerKeys(current, fileContents, network);
    final ownKey =
        convertHdPublicKey(wallet.mainnetPublicKey, QdagNetwork.mainnet);
    final stored = result.wallet.copyWith(mldsaPools: {
      for (final MapEntry(key: level, value: pools)
          in result.wallet.mldsaPools.entries)
        level: {
          for (final e in pools.entries)
            if (e.key != ownKey) e.key: e.value,
        },
    });
    await repository.setMultiSigWallet(wallet.wid, stored);
    state = stored;
    return (level: result.level, added: result.added);
  }
}

/// The selected wallet's multisig configuration, null unless it is a
/// multisig wallet.
final storedMultiSigWalletProvider =
    StateNotifierProvider.autoDispose<MultiSigWalletNotifier, MultiSigWallet?>(
        (ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  final wallet = ref.watch(walletProvider);
  return MultiSigWalletNotifier(repository: repository, wallet: wallet);
});

/// The selected multisig wallet with this cosigner's own ML-DSA key pools,
/// derived from its seed, alongside the imported ones.
final multiSigWalletProvider = Provider.autoDispose<MultiSigWallet?>((ref) {
  final stored = ref.watch(storedMultiSigWalletProvider);
  if (stored == null) return null;
  final wallet = ref.watch(walletProvider);
  final own = ref.watch(mldsaKeyPoolsProvider);
  if (own.isEmpty) return stored;
  final ownKey =
      convertHdPublicKey(wallet.mainnetPublicKey, QdagNetwork.mainnet);
  return stored.copyWith(mldsaPools: {
    for (final level in MlDsaLevel.values)
      level: {
        ...stored.poolsOf(level),
        if (!own[level].isEmpty)
          ownKey: MLDSACosignerPool(
            external: own[level].receive,
            internal: own[level].change,
          ),
      },
  });
});

/// The selected multisig wallet on the current network.
final multiSigWalletViewProvider =
    Provider.autoDispose<MultiSigWalletView?>((ref) {
  final wallet = ref.watch(multiSigWalletProvider);
  final network = ref.watch(networkProvider);
  return wallet?.forNetwork(network);
});

/// This wallet's position among its multisig cosigners on the current
/// network.
final multiSigCosignerIndexProvider = Provider.autoDispose<int?>((ref) {
  final view = ref.watch(multiSigWalletViewProvider);
  if (view == null) return null;
  final wallet = ref.watch(walletProvider);
  return view.cosignerIndexOf(wallet.mainnetPublicKey);
});
