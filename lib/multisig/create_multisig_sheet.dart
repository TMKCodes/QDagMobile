import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../qdag/bip32/bip32.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../util/ui_util.dart';
import '../widgets/app_text_field.dart';
import '../widgets/buttons.dart';
import '../widgets/sheet_widget.dart';
import 'multisig_providers.dart';

/// Parses the other cosigners' multisig keys, one per line, into mainnet
/// form. Throws a FormatException naming the first bad key.
List<String> parseCosignerKeys(
  String text, {
  required String ownKey,
  required String Function(String key) invalidKey,
  required String duplicateKey,
}) {
  final own = convertHdPublicKey(ownKey, QdagNetwork.mainnet);
  final keys = <String>[];
  for (final line in text.split(RegExp(r'[\s,]+'))) {
    final key = line.trim();
    if (key.isEmpty) continue;
    final String mainnet;
    try {
      final network = networkForKpub(key);
      BIP32.fromBase58(key, networkTypeForNetwork(network));
      mainnet = convertHdPublicKey(key, QdagNetwork.mainnet);
    } catch (_) {
      throw FormatException(invalidKey(key));
    }
    if (mainnet == own) continue;
    if (keys.contains(mainnet)) throw FormatException(duplicateKey);
    keys.add(mainnet);
  }
  return keys;
}

class CreateMultiSigSheet extends HookConsumerWidget {
  /// This recovery phrase's multisig key.
  final String ownKey;

  const CreateMultiSigSheet({super.key, required this.ownKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final styles = ref.watch(stylesProvider);
    final theme = ref.watch(themeProvider);
    final l10n = l10nOf(context);

    final keysController = useTextEditingController();
    final nameController = useTextEditingController(
        text: '${l10n.multisigHeader} ${ref.read(walletProvider).name}');
    final keysFocus = useFocusNode();
    final nameFocus = useFocusNode();
    final error = useState('');
    final required = useState(2);
    final ecdsa =
        useState(ref.read(walletProvider).kind.type == HdWalletType.ecdsa);
    final creating = useState(false);
    useListenable(keysController);

    List<String>? otherKeys() {
      try {
        return parseCosignerKeys(
          keysController.text,
          ownKey: ownKey,
          invalidKey: l10n.multisigInvalidKey,
          duplicateKey: l10n.multisigDuplicateKey,
        );
      } on FormatException {
        return null;
      }
    }

    final others = otherKeys();
    final total = (others?.length ?? 0) + 1;
    if (required.value > total) required.value = total;

    Future<void> create() async {
      final List<String> keys;
      try {
        keys = parseCosignerKeys(
          keysController.text,
          ownKey: ownKey,
          invalidKey: l10n.multisigInvalidKey,
          duplicateKey: l10n.multisigDuplicateKey,
        );
      } on FormatException catch (e) {
        error.value = e.message;
        return;
      }
      if (keys.isEmpty) {
        error.value = l10n.multisigNeedCosigners;
        return;
      }
      final name = nameController.text.trim().isEmpty
          ? l10n.multisigHeader
          : nameController.text.trim();
      final multiSig = MultiSigWallet(
        extendedPublicKeys: [ownKey, ...keys],
        minimumSignatures: required.value,
        ecdsa: ecdsa.value,
      );

      creating.value = true;
      try {
        final source = ref.read(walletProvider);
        final bundle = ref.read(walletBundleProvider.notifier);
        final wallet = await bundle.setupMultiSigWallet(
          source: source,
          name: name,
          multiSigKey: ownKey,
          ecdsa: ecdsa.value,
        );
        await ref
            .read(settingsRepositoryProvider)
            .setMultiSigWallet(wallet.wid, multiSig);
        await bundle.selectWallet(wallet, ref.read(networkIdProvider));
        if (!context.mounted) return;
        UIUtil.showSnackbar(l10n.multisigCreated, context);
        appRouter.reload(context);
      } catch (e, st) {
        ref
            .read(loggerProvider)
            .e('Failed to create multisig wallet', error: e, stackTrace: st);
        error.value = l10n.multisigError('$e');
      } finally {
        creating.value = false;
      }
    }

    return SheetWidget(
      title: l10n.multisigCreateTitle,
      mainWidget: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 16),
        children: [
          AppTextField(
            topMargin: 10,
            padding: const EdgeInsetsDirectional.only(start: 16, end: 16),
            controller: nameController,
            focusNode: nameFocus,
            hintText: l10n.walletNameHint,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.text,
            style: styles.textStyleAppTextField,
            onSubmitted: (_) => keysFocus.requestFocus(),
          ),
          AppTextField(
            topMargin: 20,
            padding: const EdgeInsetsDirectional.only(start: 16, end: 16),
            controller: keysController,
            focusNode: keysFocus,
            hintText: l10n.multisigCosignerKeysHint,
            maxLines: 6,
            autocorrect: false,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            style: styles.textStyleAddressText60,
            onChanged: (_) => error.value = '',
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(30, 20, 30, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.multisigRequiredSignatures,
                    style: styles.textStyleParagraph),
                DropdownButton<int>(
                  value: required.value,
                  dropdownColor: theme.backgroundDark,
                  items: [
                    for (var m = 1; m <= total; m++)
                      DropdownMenuItem(
                        value: m,
                        child: Text('$m / $total',
                            style: styles.textStyleParagraph),
                      ),
                  ],
                  onChanged: (m) => required.value = m ?? required.value,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 0),
            child: CheckboxListTile(
              value: ecdsa.value,
              onChanged: (value) => ecdsa.value = value ?? false,
              title: Text(l10n.multisigEcdsa, style: styles.textStyleParagraph),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: theme.primary,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(30, 8, 30, 0),
            child:
                Text(error.value, style: styles.textStyleParagraphThinPrimary),
          ),
        ],
      ),
      bottomWidget: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(children: [
          PrimaryButton(
            title: l10n.multisigCreate,
            disabled: creating.value || others == null || others.isEmpty,
            onPressed: create,
          ),
          const SizedBox(height: 16),
          PrimaryOutlineButton(
            title: l10n.close,
            onPressed: () => appRouter.pop(context),
          ),
        ]),
      ),
    );
  }
}
