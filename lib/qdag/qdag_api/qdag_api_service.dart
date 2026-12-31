import 'package:collection/collection.dart';

import 'node_history.dart';
import 'qdag_api_base.dart';
import 'types.dart';

class QdagApiService {
  final QdagApi _api;

  /// Told whether each history request succeeded, after its retries.
  final void Function(bool succeeded)? onResult;

  const QdagApiService(this._api, {this.onResult});

  NodeHistory? get nodeHistory => _api.nodeHistory;

  /// Reports the outcome of a history search made through [nodeHistory].
  Future<T> track<T>(Future<T> request) => _track(request);

  Future<T> _track<T>(Future<T> request) async {
    try {
      final result = await request;
      onResult?.call(true);
      return result;
    } catch (_) {
      onResult?.call(false);
      rethrow;
    }
  }

  Future<ExplorerHealth> getHealth() => _api.getHealth();

  Future<int> getTxCountForAddress(
    String address, {
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) {
    return _track(_api.getTxCount(
      address: address,
      retryCount: retryCount,
      retryDelay: retryDelay,
    ));
  }

  Future<List<ApiTxId>> getTxIdsForAddress(
    String address, {
    int pageSize = 500,
    int maxPages = 100,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) async {
    bool loadMore = true;
    int page = 0;
    final txIds = <ApiTxId>[];

    while (loadMore) {
      final txPage = await _track(_api.getTxIdsForAddress(
        address,
        limit: pageSize,
        offset: page * pageSize,
        retryCount: retryCount,
        retryDelay: retryDelay,
      ));
      txIds.addAll(txPage);

      page += 1;
      loadMore = txPage.length == pageSize && page < maxPages;
    }

    return txIds;
  }

  Future<List<ApiTxId>> getTxIdsForAddressPage(
    String address, {
    required int limit,
    required int offset,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) {
    return _track(_api.getTxIdsForAddress(
      address,
      limit: limit,
      offset: offset,
      retryCount: retryCount,
      retryDelay: retryDelay,
    ));
  }

  Future<List<ApiTransaction>> getTxsForAddress(
    String address, {
    ResolvePreviousOutpoints resolvePreviousOutpoints =
        ResolvePreviousOutpoints.light,
    int pageSize = 20,
    int maxPages = 100,
    required bool Function(List<ApiTransaction> txs) shouldLoadMore,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) async {
    bool loadMore = true;
    int page = 0;
    final txs = <ApiTransaction>[];

    while (loadMore) {
      final txPage = await _track(_api.getTxsForAddress(
        address,
        resolvePreviousOutpoints: resolvePreviousOutpoints,
        limit: pageSize,
        offset: page * pageSize,
        retryCount: retryCount,
        retryDelay: retryDelay,
      ));
      txs.addAll(txPage);

      page += 1;
      loadMore = txPage.length == pageSize &&
          shouldLoadMore(txPage) &&
          page < maxPages;
    }

    return txs;
  }

  Future<List<ApiTransaction>> getTxsWithIds(
    Iterable<String> ids, {
    ResolvePreviousOutpoints resolvePreviousOutpoints =
        ResolvePreviousOutpoints.light,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) async {
    if (nodeHistory case final history?) {
      return _track(history.withIds(ids));
    }
    final txs = <ApiTransaction>[];
    for (final idsSlice in ids.slices(10)) {
      final results = await _track(_api.getTransactions(
        ids: idsSlice,
        resolvePreviousOutpoints: resolvePreviousOutpoints,
        retryCount: retryCount,
        retryDelay: retryDelay,
      ));
      txs.addAll(results);
    }
    return txs;
  }

  Future<ApiTransaction?> getTxWithId(
    String id, {
    ResolvePreviousOutpoints resolvePreviousOutpoints =
        ResolvePreviousOutpoints.light,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) {
    return _track(_api.getTransaction(
      id: id,
      resolvePreviousOutpoints: resolvePreviousOutpoints,
      retryCount: retryCount,
      retryDelay: retryDelay,
    ));
  }
}
