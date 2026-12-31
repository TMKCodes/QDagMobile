import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/core_providers.dart';
import '../l10n/l10n.dart';
import '../wallet/wallet_list_widget.dart';
import '../widgets/wallet_title.dart';
import 'intro_actions_widget.dart';

class IntroWallets extends ConsumerWidget {
  const IntroWallets({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: theme.backgroundDark,
      body: SafeArea(
        minimum: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height * 0.035,
          top: MediaQuery.of(context).size.height * 0.12,
        ),
        child: Column(
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset('assets/qdag.png', width: 80, height: 80),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 16, top: 8),
                    child: WalletTitle(),
                  ),
                  const SizedBox(height: 26),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 34),
                    child: Text(
                      l10n.walletsTitle.toUpperCase(),
                      style: styles.textStyleLogoutButton,
                    ),
                  ),
                  Flexible(
                    child: const WalletListWidget(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const IntroActionsWidget(),
          ],
        ),
      ),
    );
  }
}
