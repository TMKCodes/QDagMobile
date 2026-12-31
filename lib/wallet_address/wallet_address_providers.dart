import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_providers.dart';
import '../database/boxes.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../multisig/multisig_providers.dart';
import '../settings/address_settings.dart';
import '../wallet/wallet_types.dart';
import 'mldsa_key_pool.dart';
import 'multisig_address_notifier.dart';
import 'wallet_address.dart';
import 'wallet_address_notifier.dart';

export 'address_form_providers.dart';

final addressBoxProvider = Provider.autoDispose
    .family<TypedBox<WalletAddress>, WalletInfo>((ref, wallet) {
  final db = ref.watch(dbProvider);
  final networkId = ref.watch(networkIdProvider);
  final repository = ref.watch(boxInfoRepositoryProvider);
  final boxInfo = repository.getBoxInfo(wallet.wid, networkId);
  final addressBoxKey = boxInfo.address.boxKey;
  return db.getTypedBox<WalletAddress>(addressBoxKey);
});

final addressNotifierProvider =
    ChangeNotifierProvider.autoDispose<WalletAddressNotifier>((ref) {
  final wallet = ref.watch(walletProvider);
  final network = ref.watch(networkProvider);

  final accountsBox = ref.watch(addressBoxProvider(wallet));
  final walletAuth = ref.watch(walletAuthProvider.notifier);

  final multiSig =
      wallet.kind.isMultiSig ? ref.watch(multiSigWalletProvider) : null;
  final addressGenerator =
      walletAuth.addressGenerator(network, multiSig: multiSig);
  final forms = ref.watch(addressFormResolverProvider);
  final receiveForm = ref.watch(receiveAddressFormProvider);
  final networkId = ref.watch(networkIdProvider);
  final repository = ref.watch(settingsRepositoryProvider);

  String addressName(AddressType type, int index) {
    // Kind of a hack but will do for now
    final l10n = l10nWrapper.l10n;
    if (l10n == null) {
      return type == AddressType.receive ? 'Receive $index' : 'Change $index';
    }
    return type == AddressType.receive
        ? l10n.receiveIndexParam('$index')
        : l10n.changeIndexParam('$index');
  }

  final addressForms = repository.getAddressForms(wallet.wid, networkId);
  Future<void> saveAddressForms(Map<String, AddressForm> addressForms) =>
      repository.setAddressForms(wallet.wid, networkId, addressForms);

  final WalletAddressNotifier notifier;
  if (addressGenerator is MultiSigAddressGenerator) {
    notifier = MultiSigAddressNotifier(
      addressBox: accountsBox,
      addressGenerator: addressGenerator,
      wallet: addressGenerator.wallet,
      cosigner: addressGenerator.cosigner,
      forms: forms,
      receiveForm: receiveForm,
      addressForms: addressForms,
      saveAddressForms: saveAddressForms,
      foreignLastUsed: repository.getForeignLastUsed(wallet.wid, networkId),
      saveForeignLastUsed: (lastUsed) =>
          repository.setForeignLastUsed(wallet.wid, networkId, lastUsed),
      addressNameCallback: addressName,
    );
  } else {
    notifier = WalletAddressNotifier(
      addressBox: accountsBox,
      addressGenerator: addressGenerator,
      forms: forms,
      receiveForm: receiveForm,
      addressForms: addressForms,
      saveAddressForms: saveAddressForms,
      addressNameCallback: addressName,
    );
  }

  ref.onDispose(() {
    notifier.disposed = true;
  });

  return notifier;
});

final addressMonitorProvider = Provider.autoDispose((ref) {
  // Derive ML-DSA key hashes whenever the seed becomes readable and as the
  // used indexes grow.
  ref.listen(
    walletAuthProvider.select((auth) => (auth.isLocked, auth.encryptedSecret)),
    (_, __) => ensureMlDsaKeyPools(ref, ref.read(addressNotifierProvider)),
    fireImmediately: true,
  );
  ref.listen(
    addressNotifierProvider.select(
        (value) => (value.lastUsedReceiveIndex, value.lastUsedChangeIndex)),
    (_, __) => ensureMlDsaKeyPools(ref, ref.read(addressNotifierProvider)),
  );

  ref.listen(lastBalanceChangesProvider, (_, next) {
    final addresses = next.where((_, balance) => balance != BigInt.zero).keys;
    final notifier = ref.read(addressNotifierProvider);
    notifier.markUsed(addresses);
  });

  ref.listen(
      addressNotifierProvider.select((value) => value.lastUsedReceiveIndex),
      (prev, next) async {
    if (prev == null) {
      return;
    }
    final addressNotifier = ref.read(addressNotifierProvider);
    final addresses = <String>{};
    for (int idx = prev + 1; idx < next; idx++) {
      final address = addressNotifier.getReceiveAddressWithIndex(idx);
      if (address != null && address.used == false) {
        addresses.add(address.encoded);
      }
    }
    if (addresses.isNotEmpty) {
      final txNotifier = ref.read(txNotifierProvider);
      await txNotifier.fetchNewTxsForAddresses(addresses);
    }
  });
  ref.listen(
      addressNotifierProvider.select((value) => value.lastUsedChangeIndex),
      (prev, next) async {
    if (prev == null) {
      return;
    }
    final addressNotifier = ref.read(addressNotifierProvider);
    final addresses = <String>{};
    for (int idx = prev + 1; idx < next; idx++) {
      final address = addressNotifier.getChangeAddressWithIndex(idx);
      if (address != null && address.used == false) {
        addresses.add(address.encoded);
      }
    }
    if (addresses.isNotEmpty) {
      final txNotifier = ref.read(txNotifierProvider);
      await txNotifier.fetchNewTxsForAddresses(addresses);
    }
  });

  return false;
});

final allAddressesProvider = Provider.autoDispose((ref) {
  return ref.watch(
    addressNotifierProvider.select((value) => value.allAddresses),
  );
});

final historyAddressesProvider = Provider.autoDispose((ref) {
  return ref.watch(
    addressNotifierProvider.select((value) => value.historyAddresses),
  );
});

final activeAddressesProvider = Provider.autoDispose((ref) {
  return ref.watch(
    addressNotifierProvider.select((value) => value.activeAddresses),
  );
});

final filteredAddressesOfTypeProvider =
    Provider.family.autoDispose<IList<WalletAddress>, AddressType>((ref, type) {
  final filter = ref.watch(addressFilterProvider);
  final balanceNotifier = ref.watch(balanceNotifierProvider);
  final notifier = ref.watch(addressNotifierProvider);
  final addresses = type == AddressType.receive
      ? notifier.receiveAddresses
      : notifier.changeAddresses;

  bool hasBalance(WalletAddress address) =>
      balanceNotifier.balanceForAddress(address.encoded) != Amount.zero;

  // Each path is listed in the receive form, plus any other form holding
  // coins, so switching forms never hides a balance.
  final listed = addresses.expand((address) => [
        address,
        ...notifier.allForms(address).where(
            (form) => form.encoded != address.encoded && hasBalance(form)),
      ]);
  if (filter == AddressFilter.nonZero) {
    return listed.where(hasBalance).toIList();
  }
  return listed.toIList();
});

final receiveAddressProvider = Provider.autoDispose((ref) {
  return ref.watch(
    addressNotifierProvider.select((value) => value.receiveAddress),
  );
});

final selectedAddressProvider = StateProvider.autoDispose((ref) {
  return ref.read(receiveAddressProvider);
});
