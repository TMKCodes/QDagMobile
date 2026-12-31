import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../util/ui_util.dart';

/// Tells the user when the node or the explorer the wallet relies on is
/// down or behind, and notifies when loading history or coins fails.
class StatusBar extends HookConsumerWidget {
  const StatusBar({super.key});

  // A failing source is reported once, and again only after this long, so
  // that requests failing one after another don't flood the screen.
  static const _notifyInterval = Duration(minutes: 2);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final lastNotified = useRef(<String, DateTime>{});
    void notify(String message) {
      final now = DateTime.now();
      final last = lastNotified.value[message];
      if (last != null && now.difference(last) < _notifyInterval) {
        return;
      }
      lastNotified.value[message] = now;
      UIUtil.showSnackbar(message, context);
    }

    ref.listen<bool>(explorerFetchFailedProvider, (previous, failed) {
      if (failed && previous != true) {
        notify(l10n.historyFetchFailed);
      }
    });
    ref.listen<bool>(
      utxoNotifierProvider.select((notifier) => notifier.lastRefreshFailed),
      (previous, failed) {
        if (failed && previous != true) {
          notify(l10n.utxoFetchFailed);
        }
      },
    );

    // Down when its notifications stop, or when it doesn't answer.
    final nodeInfo = ref.watch(nodeSyncedProvider);
    final nodeDown = ref.watch(networkErrorProvider) ||
        (nodeInfo is AsyncData<bool?> && nodeInfo.value == null);
    final nodeSynced = nodeInfo.valueOrNull;
    final explorerHealth = ref.watch(explorerHealthProvider).valueOrNull;
    final explorerFetchFailed = ref.watch(explorerFetchFailedProvider);

    final messages = [
      if (nodeDown)
        l10n.statusNodeDown
      else if (nodeSynced == false)
        l10n.statusNodeBehind,
      if (explorerHealth == ExplorerHealth.unreachable || explorerFetchFailed)
        l10n.statusExplorerDown
      else if (explorerHealth == ExplorerHealth.behind)
        l10n.statusExplorerBehind,
    ];

    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
      alignment: Alignment.topCenter,
      child: messages.isEmpty
          ? const SizedBox(width: double.infinity)
          : Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(14, 6, 14, 0),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: theme.primary15,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.primary60),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final message in messages)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            size: 18,
                            color: theme.primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              message,
                              style: styles.textStyleParagraphSmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}
