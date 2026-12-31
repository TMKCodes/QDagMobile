import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../qdag/qdag.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../node_settings/node_types.dart';
import '../node_settings/nodes_sheet.dart';
import '../widgets/app_simpledialog.dart';
import '../widgets/sheet_util.dart';

String networkLabel(AppLocalizations l10n, QdagNetwork network) =>
    switch (network) {
      QdagNetwork.mainnet => l10n.mainnet,
      QdagNetwork.testnet => l10n.testnet,
      QdagNetwork.devnet => 'Devnet',
      QdagNetwork.simnet => 'Simnet',
    };

/// Picks the network a new or imported wallet starts on, by selecting a node
/// of that network, as choosing a node under Settings → Network does. Only
/// networks with a configured node are offered.
class IntroNetworkPicker extends ConsumerWidget {
  const IntroNetworkPicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final selected = ref.watch(qdagNodeConfigProvider).config;
    final options = ref.watch(qdagNodeOptionsProvider);
    final networks = [
      for (final network in QdagNetwork.values)
        if (options.any((node) => node.network == network)) network,
    ];

    Future<void> pick() async {
      final network = await showAppDialog<QdagNetwork>(
        context: context,
        builder: (context) => AppSimpleDialog(
          title: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(l10n.introNetwork, style: styles.textStyleDialogHeader),
          ),
          children: [
            for (final network in networks)
              SimpleDialogOption(
                onPressed: () => appRouter.pop(context, withResult: network),
                child: Text(
                  (network == selected.network ? '• ' : '') +
                      networkLabel(l10n, network),
                  style: styles.textStyleDialogOptions,
                ),
              ),
          ],
        ),
      );
      if (network == null || network == selected.network) {
        return;
      }
      final NodeConfig node =
          options.firstWhere((node) => node.network == network);
      // No wallet is open during the intro, so there are no wallet boxes to
      // move between networks; the wallet is set up on the selected network.
      await ref.read(qdagNodeSettingsProvider.notifier).updateSelected(node);
    }

    final networkButton = TextButton(
      style: styles.defaultTextButtonStyle,
      onPressed: networks.length > 1 ? pick : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${l10n.introNetwork}: ${networkLabel(l10n, selected.network)}',
            style: styles.textStyleParagraph,
          ),
          if (networks.length > 1) Icon(Icons.arrow_drop_down, color: theme.primary),
        ],
      ),
    );

    return Column(children: [
      networkButton,
      TextButton(
        style: styles.defaultTextButtonStyle,
        onPressed: () => Sheets.showAppHeightNineSheet(
          context: context,
          theme: theme,
          widget: const ViteNodesSheet(),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                '${l10n.introNode}: ${selected.name}',
                style: styles.textStyleParagraph,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.settings_ethernet, color: theme.primary),
          ],
        ),
      ),
    ]);
  }
}
