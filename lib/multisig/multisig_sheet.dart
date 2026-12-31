import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../util/ui_util.dart';
import '../widgets/app_simpledialog.dart';
import '../widgets/buttons.dart';
import '../widgets/gradient_widgets.dart';
import '../widgets/sheet_util.dart';
import '../widgets/sheet_widget.dart';
import 'create_multisig_sheet.dart';
import 'multisig_providers.dart';
import 'pending_pskts.dart';
import 'pskt_sheet.dart';

/// Whether [pskt] spends only coins of [wallet]: each input names exactly
/// the cosigners' keys at its path.
bool psktBelongsTo(PartiallySignedTransaction pskt, MultiSigWalletView wallet) {
  for (final input in pskt.inputs) {
    final List<String> keys;
    try {
      keys = wallet.derivedExtendedPublicKeys(input.derivationPath);
    } catch (_) {
      return false;
    }
    final named = [for (final pair in input.pairs) pair.extendedPublicKey];
    if (keys.length != named.length ||
        !Iterable.generate(keys.length).every((i) => keys[i] == named[i]) ||
        input.minimumSignatures != wallet.minimumSignatures) {
      return false;
    }
  }
  return pskt.inputs.isNotEmpty;
}

class MultiSigSheet extends HookConsumerWidget {
  const MultiSigSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final wallet = ref.watch(walletProvider);
    final network = ref.watch(networkProvider);
    final hasMnemonic = ref.watch(walletHasMnemonic).asData?.value ?? false;
    final supported = !wallet.isLegacy && !wallet.isViewOnly && hasMnemonic;

    // This phrase's multisig key; reading it needs the seed.
    final ownKey = useState<String?>(null);
    useEffect(() {
      if (!supported) return null;
      if (wallet.kind.isMultiSig) {
        ownKey.value = convertHdPublicKey(wallet.mainnetPublicKey, network);
        return null;
      }
      final walletAuth = ref.read(walletAuthProvider.notifier);
      if (!walletAuth.seedAvailable) return null;
      () async {
        try {
          ownKey.value = await walletAuth.multiSigExtendedPublicKey(network);
        } catch (_) {
          ownKey.value = null;
        }
      }();
      return null;
    }, [wallet.wid, network, supported]);

    Future<void> copyKey() async {
      final key = ownKey.value;
      if (key == null) return;
      await Clipboard.setData(ClipboardData(text: key));
      if (context.mounted) UIUtil.showSnackbar(l10n.multisigKeyCopied, context);
    }

    Widget keyCard() => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
          child: GestureDetector(
            onTap: copyKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.multisigYourKey, style: styles.textStyleSubHeader),
                const SizedBox(height: 4),
                Text(
                  ownKey.value ?? '…',
                  style: styles.textStyleAddressText60,
                ),
              ],
            ),
          ),
        );

    final List<Widget> children;
    final List<Widget> actions;
    if (!supported) {
      children = [
        Padding(
          padding: const EdgeInsets.all(30),
          child:
              Text(l10n.multisigUnsupported, style: styles.textStyleParagraph),
        ),
      ];
      actions = [];
    } else if (!wallet.kind.isMultiSig) {
      children = [
        Padding(
          padding: const EdgeInsets.fromLTRB(30, 16, 30, 8),
          child: Text(l10n.multisigIntro, style: styles.textStyleParagraph),
        ),
        keyCard(),
      ];
      actions = [
        PrimaryButton(
          title: l10n.multisigCreate,
          disabled: ownKey.value == null,
          onPressed: () => Sheets.showAppHeightNineSheet(
            context: context,
            theme: theme,
            widget: CreateMultiSigSheet(ownKey: ownKey.value!),
          ),
        ),
      ];
    } else {
      final (children: hubChildren, actions: hubActions) =
          _multiSigHub(context, ref, keyCard());
      children = hubChildren;
      actions = hubActions;
    }

    return SheetWidget(
      title: l10n.multisigHeader,
      mainWidget: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            children: children,
          ),
          const ListTopGradient(),
          const ListBottomGradient(),
        ],
      ),
      bottomWidget: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(children: [
          for (final action in actions) ...[action, const SizedBox(height: 16)],
          PrimaryOutlineButton(
            title: l10n.close,
            onPressed: () => appRouter.pop(context),
          ),
        ]),
      ),
    );
  }

  ({List<Widget> children, List<Widget> actions}) _multiSigHub(
    BuildContext context,
    WidgetRef ref,
    Widget keyCard,
  ) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final view = ref.watch(multiSigWalletViewProvider);
    final cosigner = ref.watch(multiSigCosignerIndexProvider);
    final pending = ref.watch(pendingPsktsProvider);
    if (view == null || cosigner == null) {
      return (children: <Widget>[], actions: <Widget>[]);
    }
    final multiSig = view.wallet;
    int mldsaCount(MlDsaLevel level) => view.sortedExtendedPublicKeys
        .where((key) => multiSig
            .poolsOf(level)
            .containsKey(convertHdPublicKey(key, QdagNetwork.mainnet)))
        .length;

    void openPskt(PendingPskt pskt) => Sheets.showAppHeightNineSheet(
          context: context,
          theme: theme,
          widget: PsktSheet(id: pskt.id),
        );

    Future<void> signFromCosigner() async {
      final pskts = await psktsFromClipboard(context);
      if (pskts == null || !context.mounted) return;
      final notifier = ref.read(pendingPsktsProvider.notifier);
      PendingPskt? last;
      for (final pskt in pskts) {
        if (!psktBelongsTo(pskt, view)) {
          UIUtil.showSnackbar(l10n.multisigNotThisWallet, context);
          return;
        }
        last = await notifier.add(pskt);
      }
      if (last != null && context.mounted) openPskt(last);
    }

    Future<void> shareMldsaKeys() async {
      // A key file holds one level, as qdagwallet's do.
      final level = await showAppDialog<MlDsaLevel>(
        context: context,
        builder: (context) => AppSimpleDialog(
          title: Text(
            l10n.multisigShareMldsaKeys,
            style: styles.textStyleDialogHeader,
          ),
          children: [
            for (final level in MlDsaLevel.strongestFirst)
              SimpleDialogOption(
                onPressed: () => appRouter.pop(context, withResult: level),
                child: Text(level.label, style: styles.textStyleDialogOptions),
              ),
          ],
        ),
      );
      if (level == null || !context.mounted) return;
      if (!multiSig.poolsOf(level).containsKey(convertHdPublicKey(
          ref.read(walletProvider).mainnetPublicKey, QdagNetwork.mainnet))) {
        UIUtil.showSnackbar(l10n.multisigMldsaNotReady, context);
        return;
      }
      final file = exportMLDSACosignerKeys(level, multiSig, view.network);
      await SharePlus.instance.share(ShareParams(
        files: [
          XFile.fromData(
            utf8.encode(file),
            name: 'mldsa${level.number}-keys.json',
            mimeType: 'application/json',
          ),
        ],
        text: file,
      ));
    }

    Future<void> importMldsaKeys() async {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      final text = data?.text?.trim() ?? '';
      if (!context.mounted) return;
      if (text.isEmpty) {
        UIUtil.showSnackbar(l10n.multisigClipboardEmpty, context);
        return;
      }
      try {
        final result = await ref
            .read(storedMultiSigWalletProvider.notifier)
            .importMLDSAKeys(multiSig, text, view.network);
        if (context.mounted) {
          UIUtil.showSnackbar(
              l10n.multisigMldsaImported(
                  '${result.added}', result.level.label),
              context);
        }
      } on FormatException catch (e) {
        if (context.mounted) {
          UIUtil.showSnackbar(l10n.multisigError(e.message), context);
        }
      }
    }

    final children = <Widget>[
      Padding(
        padding: const EdgeInsets.fromLTRB(30, 16, 30, 8),
        child: Text(
          l10n.multisigRequiredOf(
              '${multiSig.minimumSignatures}', '${multiSig.cosignerCount}'),
          style: styles.textStyleParagraphBold,
        ),
      ),
      keyCard,
      Padding(
        padding: const EdgeInsets.fromLTRB(30, 12, 30, 4),
        child: Text(l10n.multisigCosigners, style: styles.textStyleSubHeader),
      ),
      for (final (i, key) in view.sortedExtendedPublicKeys.indexed)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 4),
          child: Text(
            '${i + 1}. ${key.substring(0, 12)}…${key.substring(key.length - 8)}'
            '${i == cosigner ? ' (${l10n.multisigYou})' : ''}',
            style: styles.textStyleAddressText60,
          ),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(30, 16, 30, 4),
        child:
            Text(l10n.multisigTransactions, style: styles.textStyleSubHeader),
      ),
      if (pending.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 4),
          child: Text(l10n.multisigNoTransactions,
              style: styles.textStyleParagraph),
        ),
      for (final p in pending)
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 30),
          title: Text(
            l10n.multisigSignatures(
                '${p.pskt.inputs.map((i) => i.signatureCount).reduce((a, b) => a < b ? a : b)}',
                '${multiSig.minimumSignatures}'),
            style: styles.textStyleParagraph,
          ),
          subtitle: Text(
            '${p.created.toLocal()}'.split('.').first,
            style: styles.textStyleAddressText60,
          ),
          trailing: Icon(Icons.chevron_right, color: theme.text60),
          onTap: () => openPskt(p),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(30, 16, 30, 4),
        child: Text(
          multiSig.supportsMLDSA
              ? [
                  for (final level in MlDsaLevel.strongestFirst)
                    l10n.multisigMldsaStatus('${mldsaCount(level)}',
                        '${multiSig.cosignerCount}', level.label),
                ].join('\n')
              : l10n.multisigMldsaUnsupported,
          style: styles.textStyleParagraph,
        ),
      ),
      if (multiSig.supportsMLDSA)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
          child: Column(children: [
            PrimaryOutlineButton(
              title: l10n.multisigShareMldsaKeys,
              onPressed: shareMldsaKeys,
            ),
            const SizedBox(height: 12),
            PrimaryOutlineButton(
              title: l10n.multisigImportMldsaKeys,
              onPressed: importMldsaKeys,
            ),
          ]),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(30, 8, 30, 0),
        child: Text(l10n.multisigPasteHint, style: styles.textStyleParagraph),
      ),
    ];
    final actions = <Widget>[
      PrimaryButton(
        title: l10n.multisigSignFromCosigner,
        onPressed: signFromCosigner,
      ),
    ];
    return (children: children, actions: actions);
  }
}
