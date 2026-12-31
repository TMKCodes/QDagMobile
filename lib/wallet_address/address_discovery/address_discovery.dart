import 'dart:math';

import '../../qdag/qdag.dart';
import '../address_forms.dart';
import '../wallet_address.dart';
import 'address_discovery_types.dart';

/// Finds a wallet's used addresses. Like qdagwallet, it checks every address
/// form of every index (P2PK, P2PKH, P2SH and, within the ML-DSA key
/// pools, P2PKH and P2SH of each level) and records the index's canonical address.
class AddressDiscovery {
  final QdagApiService api;
  final QdagClient client;
  final HdAddressGenerator addressGenerator;
  final AddressNameCallback addressNameCallback;
  final AddressFormResolver forms;

  final _cache = <(int, AddressType), WalletAddress>{};

  AddressDiscovery({
    required this.api,
    required this.client,
    required this.addressGenerator,
    required this.addressNameCallback,
    this.forms = AddressFormResolver.p2pkOnly,
  });

  /// Every form of [walletAddress]'s path, by encoded address.
  Map<String, WalletAddress> _formsOf(WalletAddress walletAddress) => {
        for (final address in forms
            .addressesFor(
              walletAddress.address,
              typeIndex: walletAddress.type.index,
              index: walletAddress.index,
            )
            .values)
          address.encoded: walletAddress,
      };

  WalletAddress get mainAddress {
    const index = 0;
    const type = AddressType.receive;
    return WalletAddress(
      index: index,
      type: type,
      name: addressNameCallback(type, index),
      address: addressGenerator.mainAddress,
      used: false,
    );
  }

  WalletDiscoveryResult get newWalletDiscoveryResult {
    const index = 0;
    final discovery = (
      receive: DiscoveryResult(
        addresses: {index: mainAddress},
        txIds: {},
        scanIndexes: ScanIndexes(start: index, scanned: index, last: index),
      ),
      change: DiscoveryResult(
        addresses: {},
        txIds: {},
        scanIndexes: ScanIndexes.empty,
      ),
    );
    return discovery;
  }

  Future<WalletAddress> getAddress({
    required int index,
    required AddressType type,
  }) async {
    if (_cache[(index, type)] case final cached?) {
      return cached;
    }
    final address = await addressGenerator.addressAtIndex(
      typeIndex: type.index,
      index: index,
    );
    final name = addressNameCallback(type, index);
    final walletAddress = WalletAddress(
      index: index,
      type: type,
      address: address,
      name: name,
      used: false,
    );
    _cache[(index, type)] = walletAddress;
    return walletAddress;
  }

  Future<Iterable<WalletAddress>> getAddresses({
    required int startIndex,
    required AddressType type,
    required int count,
  }) async {
    final addresses = <WalletAddress>[];

    for (int i = startIndex; i < startIndex + count; ++i) {
      final address = await getAddress(index: i, type: type);
      addresses.add(address);
    }

    return addresses;
  }

  Future<bool> _checkForUsedAddresses(Iterable<String> addresses) async {
    final balances = await client.getBalancesByAddresses(addresses);

    final anyUsedAddress = balances.any((balance) => balance.balance > 0);

    return anyUsedAddress;
  }

  Future<DiscoveryResult> balanceDiscoveryFor({
    required AddressType type,
    required int startIndex,
    int maxIndex = 1000,
    int batchSize = 100,
    bool Function(AddressType type, int index)? onProgress,
  }) async {
    final addresses = <int, WalletAddress>{};
    final txIds = <String, ApiTxId>{};
    int? lastUsedIndex;

    int currentIndex = startIndex;
    while (currentIndex <= maxIndex) {
      onProgress?.call(type, currentIndex);

      final count = min(batchSize, maxIndex - currentIndex + 1);
      final batch = (await getAddresses(
        startIndex: currentIndex,
        type: type,
        count: count,
      ))
          .toList();

      final byEncodedAddress = {
        for (final walletAddress in batch) ..._formsOf(walletAddress),
      };

      final balances = await client.getBalancesByAddresses(
        byEncodedAddress.keys,
      );

      for (final balance in balances.where((balance) => balance.balance > 0)) {
        final walletAddress = byEncodedAddress[balance.address];
        if (walletAddress == null) continue;

        addresses[walletAddress.index] = walletAddress.copyWith(used: true);
        lastUsedIndex = lastUsedIndex == null
            ? walletAddress.index
            : max(lastUsedIndex, walletAddress.index);

        // The node's history is searched for all addresses at once later.
        if (api.nodeHistory != null) continue;

        try {
          final txIdsForAddress = await api.getTxIdsForAddress(balance.address);
          txIds.addEntries(
            txIdsForAddress.map((txId) => MapEntry(txId.transactionId, txId)),
          );
        } catch (_) {
          // Balance discovery must not fail restore just because history fetch
          // for one funded address is temporarily unavailable.
        }
      }

      currentIndex += count;
    }

    return DiscoveryResult(
      addresses: addresses,
      txIds: txIds.values.toSet(),
      scanIndexes: ScanIndexes(
        start: startIndex,
        scanned: maxIndex,
        last: lastUsedIndex,
      ),
    );
  }

  Future<DiscoveryResult> addressDiscoveryFor({
    required AddressType type,
    required int startIndex,
    int maxGap = 5,
    int maxRetries = 3,
    int lookAhead = 100,
    bool Function(AddressType type, int index)? onProgress,
  }) async {
    int retryCount = 0;
    int currentIndex = startIndex;
    int? lastUsedIndex;

    final addresses = <int, WalletAddress>{};
    final txIds = <String, ApiTxId>{};

    int step = 0;
    final maxSteps = 1000;
    while (step++ < maxSteps) {
      try {
        onProgress?.call(type, currentIndex);

        final walletAddress = await getAddress(index: currentIndex, type: type);
        var used = false;
        for (final address in _formsOf(walletAddress).keys) {
          final txIdsForAddress = await api.getTxIdsForAddress(address);
          txIds.addEntries(
            txIdsForAddress.map((txId) => MapEntry(txId.transactionId, txId)),
          );
          used = used || txIdsForAddress.isNotEmpty;
        }

        if (used) {
          addresses[currentIndex] = walletAddress.copyWith(used: true);
          lastUsedIndex = currentIndex;
        } else {
          addresses[currentIndex] = walletAddress;
        }
        retryCount = 0;
      } catch (e) {
        retryCount += 1;
        await Future.delayed(const Duration(seconds: 1));
      }

      if (retryCount > maxRetries) {
        break;
      }

      if (currentIndex - (lastUsedIndex ?? startIndex) >= maxGap) {
        try {
          // Look ahead for possible used addresses over maxGap by checking balances
          final addresses = await getAddresses(
            startIndex: currentIndex + 1,
            type: type,
            count: lookAhead,
          );
          final hasUsedAddresses = await _checkForUsedAddresses(
            addresses.expand((address) => _formsOf(address).keys),
          );

          if (hasUsedAddresses) {
            lastUsedIndex = currentIndex;
          } else {
            break;
          }
        } catch (e) {
          break;
        }
      }

      currentIndex++;
    }

    final scanIndexes = ScanIndexes(
      start: startIndex,
      scanned: currentIndex,
      last: lastUsedIndex,
    );

    return DiscoveryResult(
      addresses: addresses,
      txIds: txIds.values.toSet(),
      scanIndexes: scanIndexes,
    );
  }

  /// Finds the used addresses among the next [count] indexes of both chains
  /// by their coins and by the transactions the node still has, for networks
  /// without an explorer. The search of the history ends after [timeLimit];
  /// it goes from newest to oldest, and the wallet reads the rest of its
  /// known addresses' history later.
  Future<WalletDiscoveryResult> nodeDiscovery(
    NodeHistory history, {
    required int startReceiveIndex,
    required int startChangeIndex,
    int count = 100,
    Duration timeLimit = const Duration(seconds: 45),
    void Function(double progress)? onProgress,
  }) async {
    final receive = await getAddresses(
      startIndex: startReceiveIndex,
      type: AddressType.receive,
      count: count,
    );
    final change = await getAddresses(
      startIndex: startChangeIndex,
      type: AddressType.change,
      count: count,
    );
    final byEncoded = {
      for (final address in receive.followedBy(change)) ..._formsOf(address),
    };

    final used = <WalletAddress>{};
    final balances = await client.getBalancesByAddresses(byEncoded.keys);
    for (final balance in balances) {
      if (balance.balance > 0) {
        if (byEncoded[balance.address] case final address?) used.add(address);
      }
    }

    final clock = Stopwatch()..start();
    final pages = history.walk(
      byEncoded.keys,
      isCancelled: () => clock.elapsed > timeLimit,
    );
    await for (final page in pages) {
      onProgress?.call(
        min(clock.elapsedMilliseconds / timeLimit.inMilliseconds, 1),
      );
      for (final address in page.expand((tx) => tx.addresses)) {
        if (byEncoded[address] case final address?) used.add(address);
      }
    }

    DiscoveryResult resultFor(AddressType type, int start) {
      final indexes = {
        for (final address in used)
          if (address.type == type)
            address.index: address.copyWith(used: true),
      };
      return DiscoveryResult(
        addresses: indexes,
        txIds: {},
        scanIndexes: ScanIndexes(
          start: start,
          scanned: start + count - 1,
          last: indexes.isEmpty ? null : indexes.keys.reduce(max),
        ),
      );
    }

    return (
      receive: resultFor(AddressType.receive, startReceiveIndex),
      change: resultFor(AddressType.change, startChangeIndex),
    );
  }

  Future<WalletDiscoveryResult> addressDiscovery({
    required int startReceiveIndex,
    required int startChangeIndex,
    int maxGap = 5,
    int maxRetries = 3,
    bool Function(AddressType type, int index)? onProgress,
  }) async {
    if (api.nodeHistory case final history?) {
      return nodeDiscovery(
        history,
        startReceiveIndex: startReceiveIndex,
        startChangeIndex: startChangeIndex,
      );
    }

    final receiveResult = await addressDiscoveryFor(
      type: AddressType.receive,
      startIndex: startReceiveIndex,
      maxGap: maxGap,
      maxRetries: maxRetries,
      onProgress: onProgress,
    );

    final changeResult = await addressDiscoveryFor(
      type: AddressType.change,
      startIndex: startChangeIndex,
      maxGap: maxGap,
      maxRetries: maxRetries,
      onProgress: onProgress,
    );

    return (receive: receiveResult, change: changeResult);
  }

  Future<WalletDiscoveryResult> balanceDiscovery({
    required int startReceiveIndex,
    required int startChangeIndex,
    int maxIndex = 1000,
    int batchSize = 100,
    bool Function(AddressType type, int index)? onProgress,
  }) async {
    final receiveResult = await balanceDiscoveryFor(
      type: AddressType.receive,
      startIndex: startReceiveIndex,
      maxIndex: maxIndex,
      batchSize: batchSize,
      onProgress: onProgress,
    );

    final changeResult = await balanceDiscoveryFor(
      type: AddressType.change,
      startIndex: startChangeIndex,
      maxIndex: maxIndex,
      batchSize: batchSize,
      onProgress: onProgress,
    );

    return (receive: receiveResult, change: changeResult);
  }
}
