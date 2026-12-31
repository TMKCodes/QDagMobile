import 'node_history.dart';
import 'types.dart';

abstract class QdagApi {
  /// Set when history comes from a node, which has no per-address index:
  /// search it for all addresses at once instead of paging through each.
  NodeHistory? get nodeHistory;

  Future<int> getTxCount({
    required String address,
    int retryCount,
    Duration retryDelay,
  });

  Future<List<ApiTxId>> getTxIdsForAddress(
    String address, {
    int limit,
    int offset,
    int retryCount,
    Duration retryDelay,
  });

  Future<List<ApiTransaction>> getTxsForAddress(
    String address, {
    ResolvePreviousOutpoints resolvePreviousOutpoints,
    int limit,
    int offset,
    int retryCount,
    Duration retryDelay,
  });

  Future<ApiTransaction> getTransaction({
    required String id,
    ResolvePreviousOutpoints resolvePreviousOutpoints,
    int retryCount,
    Duration retryDelay,
  });

  Future<List<ApiTransaction>> getTransactions({
    required Iterable<String> ids,
    ResolvePreviousOutpoints resolvePreviousOutpoints,
    int retryCount,
    Duration retryDelay,
  });

  /// Whether the explorer has indexed the network up to now.
  Future<ExplorerHealth> getHealth();
}

enum ExplorerHealth {
  upToDate,

  /// The explorer answers, but its index lags the network, so it doesn't
  /// have the latest transactions yet.
  behind,

  unreachable,
}
