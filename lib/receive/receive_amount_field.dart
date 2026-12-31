import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../util/numberutil.dart';
import '../widgets/app_text_field.dart';
import '../widgets/kas_icon_widget.dart';

final amountProvider = StateProvider.autoDispose<Amount?>((ref) => null);

class ReceiveAmountField extends HookConsumerWidget {
  final String hint;

  const ReceiveAmountField({
    Key? key,
    this.hint = '',
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final qdagFormatter = ref.watch(qdagFormatterProvider);

    final amount = ref.watch(amountProvider);

    final amountController = useTextEditingController();
    final amountFocusNode = useFocusNode();

    final amountHint = useState<String?>(null);

    final hintText = hint.isEmpty ? l10n.enterAmount : hint;

    useEffect(() {
      final listener = () {
        amountHint.value = amountFocusNode.hasFocus ? '' : null;
      };
      amountFocusNode.addListener(listener);
      return () => amountFocusNode.removeListener(listener);
    }, [amountFocusNode]);

    useEffect(() {
      if (amount != null) {
        amountController.text = NumberUtil.textFieldFormatedAmount(amount);
      }
      return null;
    }, const []);

    void onValueChanged(String text) {
      final notifier = ref.read(amountProvider.notifier);
      final value = qdagFormatter.tryParse(text);

      if (value == null) {
        notifier.state = null;
        return;
      }
      notifier.state = Amount.value(value);
    }

    void clearAmount() {
      final notifier = ref.read(amountProvider.notifier);
      notifier.state = null;
      amountController.clear();
    }

    return AppTextField(
        focusNode: amountFocusNode,
        controller: amountController,
        topMargin: 15,
        cursorColor: theme.primary,
        style: styles.textStyleParagraphPrimary,
        inputFormatters: [qdagFormatter],
        onChanged: onValueChanged,
        textInputAction: TextInputAction.done,
        maxLines: null,
        autocorrect: false,
        hintText: amountHint.value ?? hintText,
        prefixButton: TextFieldButton(
          widget: const KasIconWidget(),
        ),
        suffixButton: TextFieldButton(
          icon: Icons.clear,
          onPressed: clearAmount,
        ),
        fadeSuffixOnCondition: true,
        suffixShowFirstCondition:
            (amount?.value ?? Decimal.zero) > Decimal.zero,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textAlign: TextAlign.center,
    );
  }
}
