import '../client/qdag_client.dart';
import 'node_history.dart';
import 'qdag_api_base.dart';
import 'types.dart';

/// Answers from the wallet's own node, for networks without an explorer.
///
/// The node cannot page through one address's history, so callers check
/// [nodeHistory] and search all their addresses at once instead.
class QdagApiNode implements QdagApi {
  @override
  final NodeHistory nodeHistory;

  QdagApiNode(QdagClient client) : nodeHistory = NodeHistory(client);

  @override
  Future<ApiTransaction> getTransaction({
    required String id,
    ResolvePreviousOutpoints resolvePreviousOutpoints =
        ResolvePreviousOutpoints.light,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) async {
    final txs = await nodeHistory.withIds([id]);
    if (txs.isEmpty) {
      throw Exception('The node does not have transaction $id');
    }
    return txs.first;
  }

  @override
  Future<List<ApiTransaction>> getTransactions({
    required Iterable<String> ids,
    ResolvePreviousOutpoints resolvePreviousOutpoints =
        ResolvePreviousOutpoints.light,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) =>
      nodeHistory.withIds(ids);

  @override
  Future<int> getTxCount({
    required String address,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) =>
      throw UnsupportedError('Use nodeHistory');

  @override
  Future<List<ApiTxId>> getTxIdsForAddress(
    String address, {
    int limit = 500,
    int offset = 0,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) =>
      throw UnsupportedError('Use nodeHistory');

  @override
  Future<List<ApiTransaction>> getTxsForAddress(
    String address, {
    ResolvePreviousOutpoints resolvePreviousOutpoints =
        ResolvePreviousOutpoints.light,
    int limit = 100,
    int offset = 0,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) =>
      throw UnsupportedError('Use nodeHistory');

  // The status bar reports the node's own state.
  @override
  Future<ExplorerHealth> getHealth() async => ExplorerHealth.upToDate;
}
