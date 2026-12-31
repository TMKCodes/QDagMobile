import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../settings_advanced/receive_address_type_dialog.dart';
import '../widgets/app_simpledialog.dart';

/// A short name for [form], for lists.
String addressFormShortLabel(AddressForm form) => switch (form) {
      AddressForm.p2pk => 'P2PK',
      AddressForm.p2pkh => 'P2PKH',
      AddressForm.p2sh => 'P2SH',
      AddressForm.multisig => 'Multisig',
      AddressForm.mldsa44P2pkh => 'ML-DSA-44 P2PKH',
      AddressForm.mldsa44P2sh => 'ML-DSA-44 P2SH',
      AddressForm.mldsa44Multisig => 'ML-DSA-44 multisig',
      AddressForm.mldsa65P2pkh => 'ML-DSA-65 P2PKH',
      AddressForm.mldsa65P2sh => 'ML-DSA-65 P2SH',
      AddressForm.mldsa65Multisig => 'ML-DSA-65 multisig',
      AddressForm.mldsa87P2pkh => 'ML-DSA-87 P2PKH',
      AddressForm.mldsa87P2sh => 'ML-DSA-87 P2SH',
      AddressForm.mldsa87Multisig => 'ML-DSA-87 multisig',
    };

/// Asks which type the new receive address should be. Returns the only type
/// without asking when the wallet has just one, and null when cancelled.
Future<AddressForm?> chooseNewAddressForm(
  BuildContext context,
  WidgetRef ref,
) async {
  final available = ref.read(availableReceiveFormsProvider);
  if (available.length <= 1) {
    return available.firstOrNull ?? AddressForm.p2pk;
  }
  return showAppDialog<AddressForm>(
    context: context,
    builder: (_) => const NewAddressTypeDialog(),
  );
}

class NewAddressTypeDialog extends ConsumerWidget {
  const NewAddressTypeDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final defaultForm = ref.watch(receiveAddressFormProvider);
    final available = ref.watch(availableReceiveFormsProvider);

    return AppSimpleDialog(
      title: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          l10n.newAddressType,
          style: styles.textStyleDialogHeader,
        ),
      ),
      children: [
        for (final form in available)
          SimpleDialogOption(
            onPressed: () => appRouter.pop(context, withResult: form),
            child: Text(
              (form == defaultForm ? '• ' : '') + addressFormLabel(l10n, form),
              style: styles.textStyleDialogOptions,
            ),
          ),
      ],
    );
  }
}
