import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/core_providers.dart';
import '../qdag/qdag.dart';
import '../utxos/utxos_providers.dart';
import '../wallet_address/multisig_address_notifier.dart';
import '../wallet_address/wallet_address_providers.dart';
import '../wallet_auth/wallet_auth_providers.dart';
import 'wallet_signer.dart';

final walletSignerProvider = Provider.autoDispose<SignerBase>((ref) {
  final addressNotifier = ref.watch(addressNotifierProvider);
  final walletAuth = ref.watch(walletAuthProvider.notifier);

  if (addressNotifier is MultiSigAddressNotifier) {
    return MultiSigSigner(addressNotifier);
  }
  return WalletSigner(addressNotifier, walletAuth);
});

final walletServiceProvider = Provider.autoDispose((ref) {
  final signer = ref.watch(walletSignerProvider);
  final client = ref.watch(qdagClientProvider);

  return WalletService(
    signer: signer,
    client: client,
    onSubmitted: (tx) {
      try {
        ref.read(utxoNotifierProvider).holdBack(
              tx.inputs.map((input) => input.previousOutpoint),
            );
      } catch (_) {
        // The wallet was closed meanwhile. The transaction went through.
      }
    },
  );
});
