import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../qdag/qdag.dart';
import '../multisig/multisig_providers.dart';
import '../settings/settings_providers.dart';
import '../settings/settings_repository.dart';
import '../wallet_auth/wallet_auth_notifier.dart';
import '../wallet_auth/wallet_auth_providers.dart';
import 'address_forms.dart';
import 'mldsa_key_pool.dart';
import 'wallet_address_notifier.dart';

class MlDsaKeyPoolsNotifier extends StateNotifier<MlDsaKeyPools> {
  final SettingsRepository repository;
  final WalletAuthNotifier walletAuth;
  Future<void>? _running;

  MlDsaKeyPoolsNotifier({required this.repository, required this.walletAuth})
      : super(repository.getMlDsaKeyPools(walletAuth.state.wallet.wid));

  /// Derives every level's key hashes up to [receiveCount] and [changeCount] if the seed can
  /// be read without a prompt; otherwise it waits for the next unlock.
  Future<void> ensure({required int receiveCount, required int changeCount}) {
    if (!walletAuth.supportsMLDSA || !walletAuth.seedAvailable) {
      return Future.value();
    }
    if (state.covers(receiveCount: receiveCount, changeCount: changeCount)) {
      return Future.value();
    }
    return _running ??= () async {
      final wid = walletAuth.state.wallet.wid;
      var pools = state;
      try {
        for (final level in MlDsaLevel.strongestFirst) {
          final pool = await walletAuth.deriveMlDsaKeyPool(
            level,
            pools[level],
            receiveCount: receiveCount,
            changeCount: changeCount,
          );
          if (identical(pool, pools[level])) continue;
          await repository.setMlDsaKeyPool(wid, level, pool);
          pools = pools.withPool(level, pool);
        }
      } finally {
        // Once for all levels: every change makes the wallet's addresses
        // again. Levels derived before a failure are kept.
        if (mounted && !identical(pools, state)) state = pools;
        _running = null;
      }
    }();
  }
}

final mldsaKeyPoolsProvider =
    StateNotifierProvider.autoDispose<MlDsaKeyPoolsNotifier, MlDsaKeyPools>(
        (ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  final walletAuth = ref.watch(walletAuthProvider.notifier);
  return MlDsaKeyPoolsNotifier(repository: repository, walletAuth: walletAuth);
});

/// Keeps the ML-DSA key pools ahead of the addresses the wallet tracks.
void ensureMlDsaKeyPools(Ref ref, WalletAddressNotifier addresses) {
  const buffer = 31;
  unawaited(ref.read(mldsaKeyPoolsProvider.notifier).ensure(
        receiveCount: (addresses.lastUsedReceiveIndex + 1 + buffer)
            .clamp(kMLDSAKeyPoolInitialSize, 1 << 20),
        changeCount: (addresses.lastUsedChangeIndex + 1 + buffer)
            .clamp(kMLDSAKeyPoolInitialSize, 1 << 20),
      ));
}

final addressFormResolverProvider =
    Provider.autoDispose<AddressFormResolver>((ref) {
  final walletAuth = ref.watch(walletAuthProvider.notifier);
  final wallet = ref.watch(walletProvider);
  if (wallet.isLegacy) {
    return AddressFormResolver.p2pkOnly;
  }
  if (wallet.kind.isMultiSig) {
    final view = ref.watch(multiSigWalletViewProvider);
    if (view == null) {
      throw StateError('The multisig wallet has no cosigners');
    }
    return MultiSigFormResolver(view);
  }
  return AddressFormResolver(
    secp256k1Forms: true,
    mldsaPools:
        walletAuth.supportsMLDSA ? ref.watch(mldsaKeyPoolsProvider) : null,
  );
});

class ReceiveAddressFormNotifier extends StateNotifier<AddressForm> {
  final SettingsRepository repository;
  final String wid;

  ReceiveAddressFormNotifier({required this.repository, required this.wid})
      : super(repository.getReceiveAddressForm(wid));

  Future<void> setForm(AddressForm form) async {
    state = form;
    await repository.setReceiveAddressForm(wid, form);
  }
}

/// The address form the user chose for receiving.
final receiveAddressFormSettingProvider =
    StateNotifierProvider.autoDispose<ReceiveAddressFormNotifier, AddressForm>(
        (ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  final wallet = ref.watch(walletProvider);
  return ReceiveAddressFormNotifier(repository: repository, wid: wallet.wid);
});

/// The forms the user can receive to. ML-DSA is valid on every QDAG network
/// from genesis; its forms appear once the wallet has derived its key hashes.
final availableReceiveFormsProvider =
    Provider.autoDispose<List<AddressForm>>((ref) {
  return ref.watch(addressFormResolverProvider).forms.toList();
});

/// The form new addresses are handed out in: the chosen one while it's
/// available, otherwise the wallet's strongest. That is a secp256k1 form only
/// for wallets without ML-DSA keys: legacy and view-only ones, and multisig
/// wallets until every cosigner's ML-DSA keys are imported.
final receiveAddressFormProvider = Provider.autoDispose<AddressForm>((ref) {
  final setting = ref.watch(receiveAddressFormSettingProvider);
  final available = ref.watch(availableReceiveFormsProvider);
  return available.contains(setting) ? setting : available.first;
});
