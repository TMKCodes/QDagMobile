import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_providers.dart';
import '../wallet_address/wallet_address.dart';

final _balanceProvider =
    Provider.autoDispose.family<String, WalletAddress?>((ref, address) {
  if (address == null) {
    return ref.watch(formatedTotalBalanceProvider);
  }
  final balance = ref.watch(formatedBalanceForAddressProvider(address.encoded));
  return balance;
});

class BalanceRowWidget extends ConsumerWidget {
  final WalletAddress? address;

  const BalanceRowWidget({
    Key? key,
    this.address,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final styles = ref.watch(stylesProvider);

    final kasSymbol = ref.watch(kasSymbolProvider);
    final balance = ref.watch(_balanceProvider(address));

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      children: [
        Row(
          children: [
            Container(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: balance,
                      style: styles.textStyleBalanceAmountSmall,
                    ),
                    TextSpan(
                      text: ' $kasSymbol',
                      style: styles.textStyleTransactionUnitSmall,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class BalanceTextWidget extends ConsumerWidget {
  final WalletAddress? address;

  const BalanceTextWidget({
    Key? key,
    this.address,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final styles = ref.watch(stylesProvider);

    final kasSymbol = ref.watch(kasSymbolProvider);
    final balance = ref.watch(_balanceProvider(address));

    return Column(
      children: [
        Container(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: balance,
                  style: styles.textStyleBalanceAmountMedium,
                ),
                TextSpan(
                  text: ' $kasSymbol',
                  style: styles.textStyleTransactionUnitMedium,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
