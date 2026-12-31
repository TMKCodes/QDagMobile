import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../core/core_providers.dart';
import '../qdag/qdag.dart';
import '../util/formatters.dart';
import '../util/numberutil.dart';
import '../utxos/utxos_providers.dart';
import '../wallet_address/wallet_address_providers.dart';
import '../wallet_auth/wallet_auth_providers.dart';
import 'wallet_balance_notifier.dart';

final _addressBalanceBoxProvider = Provider.autoDispose((ref) {
  final boxInfo = ref.watch(walletBoxInfoProvider);
  final db = ref.watch(dbProvider);

  final boxKey = boxInfo.balance.boxKey;
  final box = db.getTypedBox<AddressBalance>(boxKey);

  return box;
});

final balanceNotifierProvider = ChangeNotifierProvider.autoDispose((ref) {
  final balanceBox = ref.watch(_addressBalanceBoxProvider);
  final addressNotifier = ref.watch(addressNotifierProvider.notifier);
  final client = ref.watch(qdagClientProvider);

  final notifier = WalletBalanceNotifier(
    balanceBox: balanceBox,
    addressAware: addressNotifier,
    client: client,
  );

  // Listen to address changes and refresh balances
  ref.listen(
    allAddressesProvider,
    (previous, next) async {
      final previousSet = Set.of(previous ?? <String>[]);
      final addresses = previousSet.isEmpty
          ? next
          : next.where((address) => !previousSet.contains(address));

      final log = ref.read(loggerProvider);
      log.d('Refreshing balances for $addresses');
      await notifier.refresh(addresses);
    },
    fireImmediately: true,
    onError: (error, _) {
      final log = ref.read(loggerProvider);
      log.e('Failed to refresh balances', error: error);
    },
  );

  ref.listen(utxosChangedProvider, (_, next) async {
    if (next.asData?.value case final message?) {
      final addresses = Set.of(message.removed
          .followedBy(message.added)
          .map((utxo) => utxo.address));
      await notifier.refresh(addresses);
    }
  });

  // A net for changes the node did not report.
  final timer = Timer.periodic(const Duration(minutes: 5), (_) {
    notifier.refresh(ref.read(allAddressesProvider));
  });

  ref.onDispose(() {
    timer.cancel();
    notifier.disposed = true;
  });

  return notifier;
});

final lastBalanceChangesProvider = Provider.autoDispose((ref) {
  final lastRefresh = ref.watch(
    balanceNotifierProvider.select((value) => value.lastRefreshChanges),
  );
  return lastRefresh;
});

final totalBalanceProvider = Provider.autoDispose((ref) {
  final totalBalance = ref.watch<Amount>(
    balanceNotifierProvider.select((value) => value.totalBalance),
  );
  return totalBalance;
});

final balanceForAddressProvider =
    Provider.family.autoDispose<Amount, String>((ref, address) {
  final notifier = ref.watch(balanceNotifierProvider);
  return notifier.balanceForAddress(address);
});

final formatedBalanceForAddressProvider =
    Provider.family.autoDispose<String, String>((ref, address) {
  final balance = ref.watch(balanceForAddressProvider(address));
  return NumberUtil.formatedAmount(balance);
});

final formatedTotalBalanceProvider = Provider.autoDispose((ref) {
  final balance = ref.watch(totalBalanceProvider);

  return NumberUtil.formatedAmount(balance);
});

final qdagFormatterProvider = Provider((ref) {
  final symbol = ref.watch(kasSymbolProvider);
  final format = NumberFormat.currency(name: '', symbol: symbol);
  final formatter = CurrencyFormatter(
    groupSeparator: format.symbols.GROUP_SEP,
    decimalSeparator: format.symbols.DECIMAL_SEP,
    maxDecimalDigits: TokenInfo.qdag.decimals,
    maxAmount: kMaxQdag,
  );

  return formatter;
});
