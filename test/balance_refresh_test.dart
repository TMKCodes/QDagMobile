import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:quantumdag_mobile/database/boxes.dart';
import 'package:quantumdag_mobile/qdag/grpc/rpc.pb.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/wallet_address/wallet_address_aware.dart';
import 'package:quantumdag_mobile/wallet_balance/wallet_balance_notifier.dart';

class _FakeClient extends VoidQdagClient {
  final requests = <Set<String>>[];

  @override
  Future<List<BalancesByAddressEntry>> getBalancesByAddresses(
    Iterable<String> addresses,
  ) async {
    requests.add(addresses.toSet());
    return [
      for (final address in addresses)
        BalancesByAddressEntry(address: address, balance: Int64(5)),
    ];
  }
}

class _AllAddresses implements WalletAddressAware {
  @override
  bool containsAddress(String address) => true;

  @override
  String? keyForAddress(String address) => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

void main() {
  test('balances asked for in quick succession are all fetched', () async {
    final dir = await Directory.systemTemp.createTemp('balances_test');
    Hive.init(dir.path);
    final box = await Hive.openBox<AddressBalance>('balances');
    final client = _FakeClient();
    final notifier = WalletBalanceNotifier(
      balanceBox: TypedBox(box),
      addressAware: _AllAddresses(),
      client: client,
    );

    await notifier.refresh(['a']);
    await notifier.refresh(['b']);
    await notifier.refresh(['c']);
    expect(client.requests, [
      {'a'},
    ]);
    await Future.delayed(const Duration(milliseconds: 1200));
    expect(client.requests, [
      {'a'},
      {'b', 'c'},
    ]);
    expect(notifier.totalBalance.raw, BigInt.from(15));

    await Hive.close();
    await dir.delete(recursive: true);
  });
}
