import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../transactions/recent_outpoints_provider.dart';
import '../util/ui_util.dart';
import '../widgets/app_simpledialog.dart';

/// Moves every secp256k1 coin of the wallet to its own ML-DSA-87 P2PKH
/// address, in as few transactions as the standard mass limit allows.
class QuantumSafeSweepDialog extends ConsumerStatefulWidget {
  const QuantumSafeSweepDialog({super.key});

  @override
  ConsumerState<QuantumSafeSweepDialog> createState() =>
      _QuantumSafeSweepDialogState();
}

class _QuantumSafeSweepDialogState
    extends ConsumerState<QuantumSafeSweepDialog> {
  bool _sweeping = false;
  int _total = 0;
  int _completed = 0;

  Future<void> _sweep() async {
    final l10n = l10nOf(context);
    final log = ref.read(loggerProvider);
    try {
      setState(() => _sweeping = true);

      final walletService = ref.read(walletServiceProvider);
      final addressNotifier = ref.read(addressNotifierProvider);
      final target =
          addressNotifier.mldsaChangeAddress(MlDsaLevel.mldsa87);
      if (target == null) {
        throw Exception('No ML-DSA-87 address available');
      }

      final chunks = walletService.quantumSafeSweepChunks(
        unusedSpendableUtxos(ref),
        target,
      );
      if (chunks.isEmpty) {
        if (mounted) UIUtil.showSnackbar(l10n.quantumSafeSweepNothing, context);
        return;
      }

      final recent = ref.read(recentOutpointsProvider.notifier);
      for (final utxo in chunks.expand((chunk) => chunk)) {
        recent.add(utxo.outpoint, utxo.address, utxo.utxoEntry.amount.toInt());
      }
      if (mounted) setState(() => _total = chunks.length);

      for (final chunk in chunks) {
        final sweepTx = walletService.createCompoundTx(
          compoundAddress: target,
          spendableUtxos: chunk,
          feePerInput: kFeePerInput,
        );
        final txId = await walletService.sendTransaction(sweepTx.tx);
        log.i('Quantum-safe sweep: ${chunk.length} inputs, txId=$txId');
        if (mounted) setState(() => _completed += 1);
      }
      ref.invalidate(pendingTxsProvider);

      if (mounted) UIUtil.showSnackbar(l10n.quantumSafeSweepSuccess, context);
    } catch (e, st) {
      log.e('Quantum-safe sweep failed', error: e, stackTrace: st);
      if (mounted) UIUtil.showSnackbar(l10n.quantumSafeSweepFailure, context);
    } finally {
      if (mounted) {
        setState(() => _sweeping = false);
        appRouter.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    Future<void> confirm() async {
      final authUtil = ref.read(authUtilProvider);
      final message = l10n.quantumSafeSweep;
      if (await authUtil.authenticate(context, message, message)) {
        await _sweep();
      }
    }

    return AppAlertDialog(
      title: Text(l10n.quantumSafeSweep, style: styles.textStyleDialogHeader),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.quantumSafeSweepExplanation,
            style: styles.textStyleSettingItemHeader,
          ),
          if (_sweeping) ...[
            const SizedBox(height: 16),
            LinearProgressIndicator(
                value: _total > 0 ? _completed / _total : null),
          ],
        ],
      ),
      actions: [
        TextButton(
          style: styles.dialogButtonStyle,
          onPressed: () => appRouter.pop(context),
          child:
              Text(l10n.closeUppercased, style: styles.textStyleDialogOptions),
        ),
        TextButton(
          style: styles.dialogButtonStyle,
          onPressed: _sweeping ? null : confirm,
          child: Text(
            _total > 0
                ? '${l10n.quantumSafeSweepUppercased} $_completed/$_total'
                : l10n.quantumSafeSweepUppercased,
            style: styles.textStyleDialogOptions,
          ),
        ),
      ],
      contentPadding: const EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 0.0),
    );
  }
}
