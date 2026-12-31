import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../qdag/qdag.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../widgets/app_simpledialog.dart';

String addressFormLabel(AppLocalizations l10n, AddressForm form) =>
    switch (form) {
      AddressForm.p2pk => l10n.addressFormP2pk,
      AddressForm.p2pkh => l10n.addressFormP2pkh,
      AddressForm.p2sh => l10n.addressFormP2sh,
      AddressForm.multisig => l10n.addressFormMultisig,
      AddressForm.mldsa44P2pkh ||
      AddressForm.mldsa65P2pkh ||
      AddressForm.mldsa87P2pkh =>
        l10n.addressFormMldsaP2pkh(form.mldsaLevel!.label),
      AddressForm.mldsa44P2sh ||
      AddressForm.mldsa65P2sh ||
      AddressForm.mldsa87P2sh =>
        l10n.addressFormMldsaP2sh(form.mldsaLevel!.label),
      AddressForm.mldsa44Multisig ||
      AddressForm.mldsa65Multisig ||
      AddressForm.mldsa87Multisig =>
        l10n.addressFormMldsaMultisig(form.mldsaLevel!.label),
    };

/// Chooses the form new receive and change addresses are handed out in. The
/// wallet keeps watching every form of every index either way.
class ReceiveAddressTypeDialog extends ConsumerWidget {
  const ReceiveAddressTypeDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final current = ref.watch(receiveAddressFormProvider);
    final available = ref.watch(availableReceiveFormsProvider);

    return AppSimpleDialog(
      title: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          l10n.receiveAddressType,
          style: styles.textStyleDialogHeader,
        ),
      ),
      children: [
        for (final form in available)
          SimpleDialogOption(
            onPressed: () async {
              await ref
                  .read(receiveAddressFormSettingProvider.notifier)
                  .setForm(form);
              if (context.mounted) appRouter.pop(context);
            },
            child: Text(
              (form == current ? '• ' : '') + addressFormLabel(l10n, form),
              style: styles.textStyleDialogOptions,
            ),
          ),
      ],
    );
  }
}
