import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_constants.dart';
import '../core/core_providers.dart';

/// The app's name on one centered line, smaller where it would not fit.
class WalletTitle extends ConsumerWidget {
  static const _letterSpacing = 3.0;

  const WalletTitle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Center(
        heightFactor: 1,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            // Balances the space after the last letter.
            padding: const EdgeInsets.only(left: _letterSpacing),
            child: Text(
              kWalletTitle.toUpperCase(),
              maxLines: 1,
              style: styles.textStyleSettingsHeader.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: _letterSpacing,
                color: theme.text,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
