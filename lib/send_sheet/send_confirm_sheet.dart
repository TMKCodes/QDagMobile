import 'dart:async';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../multisig/multisig_providers.dart';
import '../multisig/pending_pskts.dart';
import '../multisig/pskt_sheet.dart';
import '../util/numberutil.dart';
import '../util/ui_util.dart';
import '../utxos/utxos_selection_page.dart';
import '../wallet_address/multisig_address_notifier.dart';
import '../widgets/address_card.dart';
import '../widgets/amount_card.dart';
import '../widgets/app_text_field.dart';
import '../widgets/buttons.dart';
import '../widgets/dialog.dart';
import '../widgets/gradient_widgets.dart';
import '../widgets/sheet_util.dart';
import '../widgets/sheet_widget.dart';
import 'fee_sheet.dart';
import 'send_complete_sheet.dart';
import 'send_note_widget.dart';

class SendConfirmSheet extends HookConsumerWidget {
  final SendTx sendTx;
  final bool rbf;

  SendConfirmSheet({
    super.key,
    required this.sendTx,
    this.rbf = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final sendTxState = useState(sendTx);
    final tx = sendTxState.value;

    final toAddress = tx.toAddress;
    final amount = tx.amount;
    final fee = tx.fee;
    final note = tx.note;

    // A multisig wallet signs its own part of the transaction; the other
    // cosigners add theirs before it can be broadcast.
    Future<void> startMultiSigTransaction(
      MultiSigAddressNotifier addresses,
    ) async {
      if (rbf) {
        UIUtil.showSnackbar(l10n.multisigNotSupported, context);
        return;
      }
      final container = ProviderScope.containerOf(context, listen: false);
      final log = ref.read(loggerProvider);
      final progress = AppDialogs.showInProgressDialog(
        context,
        l10n.sendTxProgressTitle,
        l10n.sendTxProgressDescription,
      );
      try {
        final view = ref.read(multiSigWalletViewProvider)!;
        final unsigned = createUnsignedPskt(
          tx: tx.tx,
          wallet: view,
          coinOf: (input) =>
              addresses.coinOf(input.address.encoded) ??
              (throw MultiSigException(
                  '${input.address} is not a coin of this wallet')),
        );
        final signed = (await ref
                .read(walletAuthProvider.notifier)
                .signPskt(unsigned, view.network))
            .pskt;

        if (signed.isFullySigned) {
          final signedTx = extractTransaction(signed, prefix: view.prefix);
          final txId = await container
              .read(walletServiceProvider)
              .submitTransaction(signedTx);
          progress.close();
          container.invalidate(pendingTxsProvider);
          if (tx.note case final txNote?) {
            container.read(txNotesProvider).addNoteForTxId(txId, txNote);
          }
          unawaited(
            container.read(txNotifierProvider).addSentTx(signedTx, txId: txId),
          );
          if (!context.mounted) return;
          Sheets.showAppHeightNineSheet(
            context: context,
            theme: theme,
            closeOnTap: true,
            removeUntilHome: true,
            widget: SendCompleteSheet(
              amount: amount,
              toAddress: toAddress,
              txId: txId,
              note: tx.note,
            ),
          );
          return;
        }

        final pending =
            await container.read(pendingPsktsProvider.notifier).add(signed);
        progress.close();
        if (!context.mounted) return;
        UIUtil.showSnackbar(l10n.multisigSendSigned, context);
        Sheets.showAppHeightNineSheet(
          context: context,
          theme: theme,
          removeUntilHome: true,
          widget: PsktSheet(id: pending.id),
        );
      } catch (e, st) {
        progress.close();
        log.e('Failed to start multisig transaction', error: e, stackTrace: st);
        if (!context.mounted) return;
        final message = switch (e) {
          MultiSigException(:final message) => l10n.multisigError(message),
          RpcException(message: final reason) => '${l10n.sendError}: $reason',
          _ => l10n.sendError,
        };
        UIUtil.showSnackbar(message, context);
      }
    }

    Future<void> sendTransaction() async {
      final walletService = ref.read(walletServiceProvider);
      final addresses = ref.read(addressNotifierProvider);
      if (addresses is MultiSigAddressNotifier) {
        return startMultiSigTransaction(addresses);
      }

      // This sheet can be gone by the time the node answers, and its ref
      // with it; the container and the services outlive it.
      final container = ProviderScope.containerOf(context, listen: false);
      final notes = ref.read(txNotesProvider);
      final log = ref.read(loggerProvider);
      final txNotifier = ref.read(txNotifierProvider);

      final progress = AppDialogs.showInProgressDialog(
        context,
        l10n.sendTxProgressTitle,
        l10n.sendTxProgressDescription,
      );
      try {
        final signedTx = await walletService.signTransaction(tx.tx);
        final txId = await walletService.submitTransaction(signedTx, rbf: rbf);
        progress.close();

        container.invalidate(pendingTxsProvider);
        if (tx.note case final txNote?) {
          notes.addNoteForTxId(txId, txNote);
        }
        // Show it in the history now, without waiting for the explorer.
        unawaited(txNotifier.addSentTx(signedTx, txId: txId));

        if (!context.mounted) return;

        final sheet = SendCompleteSheet(
          amount: amount,
          toAddress: toAddress,
          txId: txId,
          note: tx.note,
          rbf: rbf,
        );

        Sheets.showAppHeightNineSheet(
          context: context,
          theme: theme,
          closeOnTap: true,
          removeUntilHome: true,
          widget: sheet,
        );
      } catch (e, st) {
        progress.close();
        log.e('Failed to send transaction', error: e, stackTrace: st);
        if (!context.mounted) return;

        final message = switch (e) {
          // QDAG refuses to relay spends of coins younger than its minimum
          // input age, or of unconfirmed outputs.
          RpcException(message: final reason)
              when reason.contains('minimum input age') ||
                  reason.contains('coinbase maturity') ||
                  reason.contains('not in the virtual UTXO set') =>
            l10n.sendErrorCoinsTooNew,
          RpcException(message: final reason) => '${l10n.sendError}: $reason',
          _ => l10n.sendError,
        };
        UIUtil.showSnackbar(message, context);
      }
    }

    String authMessage() {
      final symbol = ref.read(symbolProvider(amount));
      final formatedAmount = NumberUtil.formatedAmount(amount);
      return '${l10n.sendConfirm} $formatedAmount $symbol';
    }

    bool checkInsufficientBalance() {
      final balance = ref.read(totalBalanceProvider);

      return balance.raw < amount.raw + fee.raw;
    }

    Future<void> updateTx({
      List<Utxo>? selectedUtxos,
      required Amount priorityFee,
    }) async {
      final addressNotifier = ref.read(addressNotifierProvider);
      final changeAddress = await addressNotifier.nextChangeAddress;
      final spendableUtxos = ref.read(spendableUtxosProvider);
      final txBuilder = ref.read(walletServiceProvider).transactionBuilder(
            utxos: spendableUtxos,
            feePerInput: kFeePerInput,
            priorityFee: priorityFee,
          );

      final newTx = txBuilder.createUnsignedTransaction(
        toAddress: toAddress,
        amountRaw: amount.raw,
        changeAddress: changeAddress.address,
        preselectedUtxos: selectedUtxos,
      );

      sendTxState.value = tx.copyWith(
        tx: newTx,
        utxos: txBuilder.selectedUtxos,
        userSelected: selectedUtxos != null,
        change: txBuilder.change,
        changeAddress: txBuilder.changeAddress,
        baseFee: txBuilder.baseFee,
        priorityFee: txBuilder.priorityFee,
        // Inputs of different address types weigh differently.
        mass: txBuilder.massCalculator.calcTxOverallMass(tx: newTx),
      );
    }

    Future<void> selectUtxos({required Amount priorityFee}) async {
      final notifier = ref.read(selectedUtxosProvider.notifier);
      notifier.state = ISet(tx.userSelectedUtxos ?? const <Utxo>[]);

      final selectedUtxos = await Sheets.showAppHeightNineSheet<List<Utxo>>(
        context: context,
        theme: theme,
        widget: UtxosSelectionPage(tx: tx.copyWith(priorityFee: priorityFee)),
      );

      if (selectedUtxos != null && context.mounted) {
        try {
          await updateTx(
            selectedUtxos: selectedUtxos,
            priorityFee: priorityFee,
          );
        } catch (_) {
          UIUtil.showSnackbar(l10n.insufficientBalance, context);
        }
      }
    }

    Future<void> adjustFee({Amount? requiredPriorityFee}) async {
      Amount priorityFee = tx.priorityFee;
      if (requiredPriorityFee != null &&
          requiredPriorityFee.raw > priorityFee.raw) {
        priorityFee = requiredPriorityFee;
      }

      final newPriorityFee = await Sheets.showAppHeightNineSheet<Amount>(
        context: context,
        widget: FeeSheet(
          baseFee: tx.baseFee,
          priorityFee: priorityFee,
          txMass: tx.mass,
          rbf: rbf,
        ),
        theme: theme,
      );

      if (newPriorityFee != null) {
        try {
          await updateTx(
            selectedUtxos: tx.userSelectedUtxos,
            priorityFee: newPriorityFee,
          );
        } catch (e) {
          if (!context.mounted) {
            return;
          }
          if (tx.userSelected) {
            selectUtxos(priorityFee: newPriorityFee);
          } else {
            UIUtil.showSnackbar(l10n.insufficientBalance, context);
            appRouter.pop(context);
          }
        }
      }
    }

    Future<void> onConfirm() async {
      final symbol = ref.read(kasSymbolProvider);
      final insufficientBalance = checkInsufficientBalance();
      if (insufficientBalance) {
        AppDialogs.showInfoDialog(
          context,
          l10n.insufficientBalance,
          l10n.insufficientBalanceDetails.replaceAll('QDAG', symbol),
        );
        return;
      }

      // handle RBF
      if (rbf) {
        final pendingTx = ref.read(txNotifierProvider).pendingTxs.first;
        final fees = pendingTx.fees;
        if (tx.fee.raw <= fees.baseFee.raw + fees.priorityFee.raw) {
          final requiredPriorityFee =
              Amount.raw(fees.priorityFee.raw + BigInt.one);
          adjustFee(requiredPriorityFee: requiredPriorityFee);
          return;
        }
      }

      // Authenticate
      final walletAuth = ref.read(walletAuthProvider.notifier);
      final authUtil = ref.read(authUtilProvider);
      bool auth = false;
      if (walletAuth.needsPasswordAuth) {
        auth = await authUtil.authenticateWithPassword(
          context,
          validator: (password) => walletAuth.unlock(password: password),
        );
      } else {
        final message = authMessage();
        auth = await authUtil.authenticate(context, message, message);
      }
      if (auth) {
        await sendTransaction();
      }
    }

    return SheetWidget(
      title: l10n.sendConfirm,
      mainWidget: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(top: 20, bottom: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AmountCard(
                  amount: amount,
                  rightButton: TextFieldButton(
                    icon: Icons.sort,
                    onPressed: () => selectUtxos(priorityFee: tx.priorityFee),
                  ),
                ),
                // "TO" text
                Container(
                  margin: const EdgeInsets.only(top: 30, bottom: 10),
                  child: Text(
                    l10n.sendToAddressTitle.toUpperCase(),
                    style: styles.textStyleSubHeader,
                  ),
                ),
                AddressCard(address: toAddress),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 10, 30, 0),
                  child: Text(
                    '${l10n.addressTypeHeader}: '
                    '${addressVersionName(toAddress.version)}',
                    style: styles.textStyleParagraph,
                    textAlign: TextAlign.center,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 30, bottom: 10),
                  child: Text(
                    l10n.fee.toUpperCase(),
                    style: styles.textStyleSubHeader,
                  ),
                ),
                AmountCard(
                  amount: fee,
                  rightButton: TextFieldButton(
                    icon: Icons.add,
                    onPressed: adjustFee,
                  ),
                ),
                if (note != null)
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 30,
                      bottom: 10,
                    ),
                    child: SendNoteWidget(note: note),
                  ),
              ],
            ),
          ),
          const ListTopGradient(),
          const ListBottomGradient(),
        ],
      ),
      bottomWidget: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          children: [
            PrimaryButton(
              title: l10n.confirm,
              onPressed: onConfirm,
            ),
            const SizedBox(height: 16),
            PrimaryOutlineButton(
              title: l10n.cancel,
              onPressed: () => appRouter.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
