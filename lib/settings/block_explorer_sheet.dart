import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_icons.dart';
import '../app_providers.dart';
import '../app_router.dart';
import '../l10n/l10n.dart';
import '../util/user_data_util.dart';
import '../widgets/app_text_field.dart';
import '../widgets/buttons.dart';
import '../widgets/sheet_widget.dart';
import '../widgets/validation_text.dart';
import 'block_explorers.dart';

/// Sets the explorer website of the current network. Without one, the
/// history comes from the node.
class BlockExplorerSheet extends HookConsumerWidget {
  const BlockExplorerSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final controller = useTextEditingController(
      text: ref.read(blockExplorerProvider)?.url ?? '',
    );
    final error = useState('');

    Future<void> save() async {
      final explorer = BlockExplorer.tryParse(controller.text);
      if (explorer == null && controller.text.trim().isNotEmpty) {
        error.value = l10n.blockExplorerInvalid;
        return;
      }
      await ref.read(blockExplorerSettingsProvider.notifier).updateBlockExplorer(
            explorer,
            networkId: ref.read(networkIdProvider),
          );
      if (context.mounted) {
        appRouter.pop(context);
      }
    }

    Future<void> paste() async {
      final text = await UserDataUtil.getClipboardText(DataType.RAW);
      if (text != null) {
        controller.text = text;
      }
    }

    return SheetWidget(
      title: l10n.blockExplorer,
      mainWidget: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(40, 30, 40, 0),
            child: Text(
              l10n.blockExplorerDescription,
              style: styles.textStyleParagraph,
            ),
          ),
          AppTextField(
            controller: controller,
            cursorColor: theme.primary,
            style: styles.textStyleParagraphNormal,
            hintText: l10n.blockExplorerHint,
            textInputAction: TextInputAction.done,
            keyboardType: TextInputType.url,
            autocorrect: false,
            onChanged: (_) => error.value = '',
            onSubmitted: (_) => save(),
            suffixButton: TextFieldButton(
              icon: AppIcons.paste,
              onPressed: paste,
            ),
          ),
          ValidationText(error.value),
        ],
      ),
      bottomWidget: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(children: [
          PrimaryButton(title: l10n.save, onPressed: save),
          const SizedBox(height: 16),
          PrimaryOutlineButton(
            title: l10n.cancel,
            onPressed: () => appRouter.pop(context),
          ),
        ]),
      ),
    );
  }
}
