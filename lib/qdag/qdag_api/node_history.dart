import 'package:collection/collection.dart';

import '../client/qdag_client.dart';
import '../grpc/rpc.pb.dart';
import 'types.dart';

/// [entry] as the explorer would report it, with the coins it spent resolved.
ApiTransaction apiTransactionFromEntry(RpcTransactionEntry entry) {
  final tx = ApiTransaction.fromRpc(entry.transaction);
  if (entry.isInMempool) {
    return tx;
  }
  return tx.copyWith(
    subnetworkId: entry.transaction.subnetworkId,
    blockHash: [entry.transaction.verboseData.blockHash],
    isAccepted: true,
    acceptingBlockHash: entry.acceptingBlockHash,
    acceptingBlockBlueScore: entry.acceptingBlockBlueScore.toInt(),
    inputs: [
      for (final (index, input) in tx.inputs.indexed)
        if (index < entry.spentCoins.length &&
            entry.spentCoins[index].address.isNotEmpty)
          input.copyWith(
            previousOutpointAddress: entry.spentCoins[index].address,
            previousOutpointAmount:
                entry.spentCoins[index].utxoEntry.amount.toInt(),
          )
        else
          input,
    ],
  );
}

/// Transaction history straight from a node's GetTransactions RPC.
///
/// The node has no index of transactions. It walks down the selected chain
/// from the tip and answers about once a second with what it found so far, so
/// a search has to say how far down it needs to go. Nothing below the node's
/// pruning point can be found.
class NodeHistory {
  /// The most addresses or IDs one request can filter by (the node's
  /// maxTransactionFilters).
  static const maxFilters = 1000;

  final QdagClient client;

  const NodeHistory(this.client);

  Future<int> tipBlueScore() async =>
      (await client.getVirtualSelectedParentBlueScore()).toInt();

  /// The accepted transactions that pay or spend from [addresses], newest
  /// first, a page for each answer of the node. Pages can be empty.
  ///
  /// Stops below the blue score [downTo], or at the pruning point without it.
  /// [isCancelled] is asked between requests.
  Stream<List<ApiTransaction>> walk(
    Iterable<String> addresses, {
    int? downTo,
    bool Function()? isCancelled,
  }) async* {
    for (final slice in addresses.toSet().slices(maxFilters)) {
      var startHash = '';
      do {
        if (isCancelled?.call() ?? false) {
          return;
        }
        final page = await client.getTransactions(
          addresses: slice,
          startHash: startHash,
          limit: 200,
        );
        yield page.entries.map(apiTransactionFromEntry).toList();

        startHash = page.nextStartHash;
        if (startHash.isNotEmpty && downTo != null) {
          final block = await client.getBlockByHash(
            startHash,
            includeTransactions: false,
          );
          if (block.verboseData.blueScore.toInt() < downTo) {
            break;
          }
        }
      } while (startHash.isNotEmpty);
    }
  }

  /// When to look for the transactions behind a change of coins. The node
  /// reports a coin as soon as its virtual block accepts it, but finds the
  /// transaction only when a chain block has, usually moments later.
  static const lookAgainAfter = [
    Duration.zero,
    Duration(seconds: 1),
    Duration(seconds: 2),
    Duration(seconds: 4),
    Duration(seconds: 8),
    Duration(seconds: 15),
  ];

  /// The accepted transactions behind [changes] of the wallet's coins, as
  /// the node finds them. [isCancelled] is asked between requests.
  Stream<List<ApiTransaction>> behindCoinChanges(
    UtxosChangedNotificationMessage changes, {
    List<Duration> delays = lookAgainAfter,
    bool Function()? isCancelled,
  }) async* {
    final missing = {
      for (final entry in changes.added) entry.outpoint.transactionId,
    };
    final spent = {
      for (final entry in changes.removed)
        (entry.outpoint.transactionId, entry.outpoint.index): entry.address,
    };

    for (final delay in delays) {
      await Future.delayed(delay);
      if (isCancelled?.call() ?? false) {
        return;
      }

      final found = <String, ApiTransaction>{};
      void add(Iterable<ApiTransaction> txs) {
        for (final tx in txs.where((tx) => tx.isAccepted)) {
          found[tx.transactionId] = tx;
          missing.remove(tx.transactionId);
          for (final input in tx.inputs) {
            spent.remove((
              input.previousOutpointHash,
              input.previousOutpointIndex.toInt(),
            ));
          }
        }
      }

      add(await withIds(missing, maxRequests: 1));
      // Until all new coins are explained, one may be the change of a payment.
      if (missing.isEmpty) {
        for (final slice in spent.values.toSet().slices(maxFilters)) {
          // It was accepted just now, so it is among the newest.
          final page = await client.getTransactions(addresses: slice, limit: 20);
          add(page.entries.map(apiTransactionFromEntry));
        }
      }
      if (found.isNotEmpty) {
        yield found.values.toList();
      }
      if (missing.isEmpty && spent.isEmpty) {
        return;
      }
    }
  }

  /// The transactions with [ids] that the node finds within [maxRequests]
  /// requests, each of which searches for about a second.
  Future<List<ApiTransaction>> withIds(
    Iterable<String> ids, {
    int maxRequests = 3,
  }) async {
    final found = <String, ApiTransaction>{};
    for (final slice in ids.toSet().slices(maxFilters)) {
      final missing = slice.toSet();
      var startHash = '';
      for (var i = 0; i < maxRequests && missing.isNotEmpty; i++) {
        final page = await client.getTransactions(
          transactionIds: missing,
          startHash: startHash,
        );
        for (final entry in page.entries) {
          final tx = apiTransactionFromEntry(entry);
          found[tx.transactionId] = tx;
          missing.remove(tx.transactionId);
        }
        startHash = page.nextStartHash;
        if (startHash.isEmpty) {
          break;
        }
      }
    }
    return found.values.toList();
  }
}
