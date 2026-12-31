import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../util/numberutil.dart';
import '../util/ui_util.dart';
import '../widgets/buttons.dart';
import '../widgets/dialog.dart';
import '../widgets/gradient_widgets.dart';
import '../widgets/sheet_widget.dart';
import 'multisig_providers.dart';
import 'pending_pskts.dart';
import 'pskt_summary.dart';

/// Signs [pskt] with this wallet after asking the user, as sending does.
/// Returns the signed copy, or null when the user cancelled.
Future<PartiallySignedTransaction?> authenticateAndSignPskt(
  BuildContext context,
  WidgetRef ref,
  PartiallySignedTransaction pskt,
) async {
  final l10n = l10nOf(context);
  final walletAuth = ref.read(walletAuthProvider.notifier);
  final authUtil = ref.read(authUtilProvider);
  final bool auth;
  if (walletAuth.needsPasswordAuth) {
    auth = await authUtil.authenticateWithPassword(
      context,
      validator: (password) => walletAuth.unlock(password: password),
    );
  } else {
    auth = await authUtil.authenticate(
        context, l10n.multisigSign, l10n.multisigSign);
  }
  if (!auth) return null;
  final result = await walletAuth.signPskt(pskt, ref.read(networkProvider));
  return result.pskt;
}

/// Reads one or more partially signed transactions from the clipboard.
Future<List<PartiallySignedTransaction>?> psktsFromClipboard(
  BuildContext context,
) async {
  final l10n = l10nOf(context);
  final data = await Clipboard.getData(Clipboard.kTextPlain);
  final text = data?.text?.trim() ?? '';
  if (text.isEmpty) {
    if (context.mounted)
      UIUtil.showSnackbar(l10n.multisigClipboardEmpty, context);
    return null;
  }
  try {
    return decodePsktsFromHex(text);
  } catch (_) {
    if (context.mounted) {
      UIUtil.showSnackbar(l10n.multisigInvalidTransaction, context);
    }
    return null;
  }
}

class PsktSheet extends ConsumerWidget {
  /// The pending transaction's id (PendingPskt.id).
  final String id;

  const PsktSheet({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final pending =
        ref.watch(pendingPsktsProvider).where((p) => p.id == id).firstOrNull;
    final view = ref.watch(multiSigWalletViewProvider);
    final cosigner = ref.watch(multiSigCosignerIndexProvider);
    final addresses = ref.watch(addressNotifierProvider);
    if (pending == null || view == null || cosigner == null) {
      return SheetWidget(
        title: l10n.multisigTransactionTitle,
        mainWidget: const SizedBox(),
        bottomWidget: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: PrimaryOutlineButton(
            title: l10n.close,
            onPressed: () => appRouter.pop(context),
          ),
        ),
      );
    }
    final pskt = pending.pskt;
    final summary = summarizePskt(
      pskt,
      wallet: view,
      cosigner: cosigner,
      isOwnAddress: addresses.containsAddress,
    );
    final symbol = ref.watch(kasSymbolProvider);
    String amount(Amount a) => '${NumberUtil.formatedAmount(a)} $symbol';

    void reportError(Object e) {
      final message = e is MultiSigException ? e.message : '$e';
      UIUtil.showSnackbar(l10n.multisigError(message), context);
    }

    Future<void> sign() async {
      try {
        final signed = await authenticateAndSignPskt(context, ref, pskt);
        if (signed == null) return;
        await ref.read(pendingPsktsProvider.notifier).add(signed);
      } on MultiSigException catch (e) {
        if (!context.mounted) return;
        reportError(e);
      }
    }

    Future<void> share() async {
      await SharePlus.instance.share(ShareParams(
        text: encodePsktsToHex([pskt]),
        subject: l10n.multisigShareSubject,
      ));
    }

    Future<void> copy() async {
      await Clipboard.setData(ClipboardData(text: encodePsktsToHex([pskt])));
      if (context.mounted) UIUtil.showSnackbar(l10n.multisigCopied, context);
    }

    Future<void> addSignatures() async {
      final pskts = await psktsFromClipboard(context);
      if (pskts == null || !context.mounted) return;
      final merged = pskt.copy();
      var added = 0;
      try {
        for (final other in pskts) {
          added += mergePskt(merged, other);
        }
      } on MultiSigException catch (e) {
        reportError(e);
        return;
      }
      await ref.read(pendingPsktsProvider.notifier).add(merged);
      if (context.mounted) {
        UIUtil.showSnackbar(l10n.multisigSignaturesAdded('$added'), context);
      }
    }

    Future<void> broadcast() async {
      try {
        final tx = extractTransaction(pskt, prefix: view.prefix);
        final client = ref.read(qdagClientProvider);
        await client.submitTransaction(tx.toRpc());
        ref.invalidate(pendingTxsProvider);
        await ref.read(pendingPsktsProvider.notifier).remove(id);
        if (!context.mounted) return;
        UIUtil.showSnackbar(l10n.multisigBroadcasted, context);
        appRouter.pop(context);
      } catch (e, st) {
        ref.read(loggerProvider).e('Failed to broadcast multisig transaction',
            error: e, stackTrace: st);
        if (!context.mounted) return;
        final reason = e is RpcException ? e.message : '$e';
        UIUtil.showSnackbar('${l10n.sendError}: $reason', context);
      }
    }

    void delete() {
      AppDialogs.showConfirmDialog(
        context,
        l10n.multisigDelete,
        l10n.multisigDeleteConfirm,
        l10n.multisigDelete.toUpperCase(),
        () async {
          await ref.read(pendingPsktsProvider.notifier).remove(id);
          if (context.mounted) appRouter.pop(context);
        },
      );
    }

    Widget outputRow(PsktOutputSummary output) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                output.isOwn
                    ? l10n.multisigChangeOutput
                    : l10n.multisigToAddress,
                style: styles.textStyleSubHeader,
              ),
              Text(
                output.address?.encoded ?? '?',
                style: styles.textStyleAddressText60,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              Text(amount(output.amount), style: styles.textStyleParagraph),
            ],
          ),
        );

    return SheetWidget(
      title: l10n.multisigTransactionTitle,
      mainWidget: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.only(top: 16, bottom: 16),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  amount(summary.sent),
                  style: styles.textStyleHeader(context),
                  textAlign: TextAlign.center,
                ),
              ),
              for (final output in summary.outputs) outputRow(output),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 6),
                child: Text('${l10n.fee}: ${amount(summary.fee)}',
                    style: styles.textStyleParagraph),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 6),
                child: Text(
                  l10n.multisigSignatures(
                      '${summary.signatures}', '${summary.requiredSignatures}'),
                  style: styles.textStyleParagraphBold,
                ),
              ),
              if (summary.signedByMe)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Text(l10n.multisigSignedByYou,
                      style: styles.textStyleParagraph),
                ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(children: [
                  PrimaryOutlineButton(
                    title: l10n.multisigShare,
                    onPressed: share,
                  ),
                  const SizedBox(height: 12),
                  PrimaryOutlineButton(title: l10n.copy, onPressed: copy),
                  const SizedBox(height: 12),
                  if (!summary.fullySigned) ...[
                    PrimaryOutlineButton(
                      title: l10n.multisigAddSignatures,
                      onPressed: addSignatures,
                    ),
                    const SizedBox(height: 12),
                  ],
                  PrimaryOutlineButton(
                    title: l10n.multisigDelete,
                    onPressed: delete,
                  ),
                ]),
              ),
            ],
          ),
          const ListTopGradient(),
          const ListBottomGradient(),
        ],
      ),
      bottomWidget: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(children: [
          if (summary.fullySigned)
            PrimaryButton(title: l10n.multisigBroadcast, onPressed: broadcast)
          else if (!summary.signedByMe)
            PrimaryButton(title: l10n.multisigSign, onPressed: sign),
          if (summary.fullySigned || !summary.signedByMe)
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
