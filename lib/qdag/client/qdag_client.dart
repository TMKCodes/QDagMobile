import 'dart:async';

import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';

import '../grpc/messages.pb.dart';
import '../grpc/rpc.pb.dart';
import '../network.dart';
import 'node_connection.dart';

class RpcException implements Exception {
  final RPCError error;

  const RpcException(this.error);

  String get message => error.message;

  @override
  String toString() => message;
}

class VoidQdagClient extends QdagClient {
  VoidQdagClient() : super(const _NoConnection());

  @override
  Future<QDAGMessage> _singleRequest(
    QDAGMessage message, {
    Duration timeout = const Duration(seconds: 30),
  }) async {
    return QDAGMessage();
  }

  @override
  Stream<QDAGMessage> _streamRequest(QDAGMessage message) {
    return StreamController<QDAGMessage>().stream;
  }

  @override
  Future<void> close() async {}

  @override
  Future<void> terminate() async {}
}

class _NoConnection implements NodeConnection {
  const _NoConnection();

  @override
  Stream<QDAGMessage> send(QDAGMessage message) => const Stream.empty();

  @override
  Future<void> shutdown() async {}

  @override
  Future<void> terminate() async {}
}

class QdagClient {
  final NodeConnection connection;

  QdagClient(this.connection);

  /// [url] is a node's `host:port`, or the address of a web bridge, such as
  /// `wss://wallet.example.com/rpc/testnet`.
  factory QdagClient.url(String url, {bool isSecure = false}) {
    if (usesBridge(url)) {
      return QdagClient(
        BridgeConnection(bridgeUri(url, isSecure: isSecure)),
      );
    }

    final components = url.split(':');
    final host = components.first;
    final port = int.tryParse(components.last) ?? kMainnetRpcPort;

    final channel = ClientChannel(
      host,
      port: port,
      options: ChannelOptions(
        credentials: isSecure
            ? ChannelCredentials.secure()
            : ChannelCredentials.insecure(),
        connectionTimeout: Duration(minutes: 10),
        idleTimeout: Duration(minutes: 10),
        // An unreachable node should fail fast, so the app can show the
        // network error and reconnect instead of waiting for minutes.
        connectTimeout: Duration(seconds: 20),
      ),
    );

    return QdagClient(GrpcConnection(channel));
  }

  Future<void> close() => connection.shutdown();

  Future<void> terminate() => connection.terminate();

  Future<QDAGMessage> _singleRequest(
    QDAGMessage message, {
    Duration timeout = const Duration(seconds: 30),
  }) async {
    final response = Completer<QDAGMessage>();
    final subscription = connection.send(message).listen(
      (message) {
        if (!response.isCompleted) response.complete(message);
      },
      onError: (Object e, StackTrace st) {
        if (!response.isCompleted) response.completeError(e, st);
      },
      onDone: () {
        if (!response.isCompleted) {
          response.completeError(StateError('The node did not answer'));
        }
      },
    );

    try {
      return await response.future.timeout(
        timeout,
        onTimeout: () => throw TimeoutException(
          'No response from the node in ${timeout.inSeconds} seconds',
        ),
      );
    } finally {
      // Not awaited: the answer is here already.
      subscription.cancel().ignore();
    }
  }

  Stream<QDAGMessage> _streamRequest(QDAGMessage message) =>
      connection.send(message);

  Future<List<BalancesByAddressEntry>> getBalancesByAddresses(
    Iterable<String> addresses,
  ) async {
    final message = QDAGMessage(
      getBalancesByAddressesRequest: GetBalancesByAddressesRequestMessage(
        addresses: addresses,
      ),
    );

    final response = await _singleRequest(message);
    final error = response.getBalancesByAddressesResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }
    return response.getBalancesByAddressesResponse.entries;
  }

  Future<List<UtxosByAddressesEntry>> getUtxosByAddresses(
    Iterable<String> addresses,
  ) async {
    final message = QDAGMessage(
      getUtxosByAddressesRequest: GetUtxosByAddressesRequestMessage(
        addresses: addresses,
      ),
    );

    // Wallets with many coins get large responses.
    final result = await _singleRequest(
      message,
      timeout: const Duration(seconds: 60),
    );

    final error = result.getUtxosByAddressesResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }
    return result.getUtxosByAddressesResponse.entries;
  }

  Stream<UtxosChangedNotificationMessage> notifyUtxosChanged(
    Iterable<String> addresses,
  ) {
    final message = QDAGMessage(
      notifyUtxosChangedRequest: NotifyUtxosChangedRequestMessage(
        addresses: addresses,
      ),
    );

    final response = _streamRequest(message);

    final result = response.map((event) {
      final error = event.notifyUtxosChangedResponse.error;
      if (error.message.isNotEmpty) {
        throw RpcException(error);
      }
      return event.utxosChangedNotification;
    }).skip(1);

    return result;
  }

  Future<void> stopNotifyingUtxosChanged(List<String> addresses) async {
    final message = QDAGMessage(
      stopNotifyingUtxosChangedRequest: StopNotifyingUtxosChangedRequestMessage(
        addresses: addresses,
      ),
    );

    final response = await _singleRequest(message);
    final error = response.stopNotifyingUtxosChangedResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }
  }

  // Submit Transaction

  Future<String> submitTransaction(
    RpcTransaction transaction, {
    bool allowOrphan = false,
  }) async {
    final message = QDAGMessage(
      submitTransactionRequest: SubmitTransactionRequestMessage(
        transaction: transaction,
        allowOrphan: allowOrphan,
      ),
    );

    final result = await _singleRequest(message);
    final error = result.submitTransactionResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.submitTransactionResponse.transactionId;
  }

  Future<({String transactionId, RpcTransaction replacedTransaction})>
      submitTransactionReplacement(RpcTransaction transaction) async {
    final message = QDAGMessage(
      submitTransactionReplacementRequest:
          SubmitTransactionReplacementRequestMessage(
        transaction: transaction,
      ),
    );

    final result = await _singleRequest(message);
    final response = result.submitTransactionReplacementResponse;

    final error = response.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return (
      transactionId: response.transactionId,
      replacedTransaction: response.replacedTransaction,
    );
  }

  // Transaction history

  /// See NodeHistory, which searches with this.
  Future<GetTransactionsResponseMessage> getTransactions({
    Iterable<String> transactionIds = const [],
    Iterable<String> addresses = const [],
    String startHash = '',
    int limit = 0,
  }) async {
    final message = QDAGMessage(
      getTransactionsRequest: GetTransactionsRequestMessage(
        transactionIds: transactionIds,
        addresses: addresses,
        startHash: startHash,
        limit: limit,
      ),
    );

    final result = await _singleRequest(message);
    // An empty answer must not pass for an empty history.
    if (!result.hasGetTransactionsResponse()) {
      throw StateError('The node did not answer GetTransactions');
    }
    final response = result.getTransactionsResponse;
    if (response.error.message.isNotEmpty) {
      throw RpcException(response.error);
    }
    return response;
  }

  // Fee Estimate

  Future<RpcFeeEstimate> getFeeEstimate() async {
    final message = QDAGMessage(
      getFeeEstimateRequest: GetFeeEstimateRequestMessage(),
    );

    final result = await _singleRequest(message);
    final error = result.getFeeEstimateResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.getFeeEstimateResponse.estimate;
  }

  // Mempool

  Future<MempoolEntry> getMempoolEntry({
    required String txId,
    bool includeOrphanPool = true,
    bool filterTransactionPool = true,
  }) async {
    final message = QDAGMessage(
      getMempoolEntryRequest: GetMempoolEntryRequestMessage(
        txId: txId,
        includeOrphanPool: includeOrphanPool,
        filterTransactionPool: filterTransactionPool,
      ),
    );

    final result = await _singleRequest(message);
    final error = result.getMempoolEntryResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.getMempoolEntryResponse.entry;
  }

  Future<List<MempoolEntry>> getMempoolEntries({
    bool includeOrphanPool = true,
    bool filterTransactionPool = true,
  }) async {
    final message = QDAGMessage(
      getMempoolEntriesRequest: GetMempoolEntriesRequestMessage(
        includeOrphanPool: includeOrphanPool,
        filterTransactionPool: filterTransactionPool,
      ),
    );

    final result = await _singleRequest(message);
    final error = result.getMempoolEntriesResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.getMempoolEntriesResponse.entries;
  }

  Future<List<MempoolEntryByAddress>> getMempoolEntriesByAddresses(
    Iterable<String> addresses, {
    bool filterTransactionPool = true,
    bool includeOrphanPool = true,
  }) async {
    final message = QDAGMessage(
      getMempoolEntriesByAddressesRequest:
          GetMempoolEntriesByAddressesRequestMessage(
        addresses: addresses,
        filterTransactionPool: filterTransactionPool,
        includeOrphanPool: includeOrphanPool,
      ),
    );

    final result = await _singleRequest(message);
    final error = result.getMempoolEntriesByAddressesResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.getMempoolEntriesByAddressesResponse.entries;
  }

  // Network info

  Future<String> getCurrentNetwork() async {
    final message = QDAGMessage(
      getCurrentNetworkRequest: GetCurrentNetworkRequestMessage(),
    );

    final result = await _singleRequest(message);
    final error = result.getCurrentNetworkResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.getCurrentNetworkResponse.currentNetwork;
  }

  Future<GetBlockDagInfoResponseMessage> getBlockDagInfo() async {
    final message = QDAGMessage(
      getBlockDagInfoRequest: GetBlockDagInfoRequestMessage(),
    );

    final result = await _singleRequest(message);
    final error = result.getBlockDagInfoResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.getBlockDagInfoResponse;
  }

  // Get Info

  Future<GetInfoResponseMessage> getInfo() async {
    final message = QDAGMessage(
      getInfoRequest: GetInfoRequestMessage(),
    );

    final result = await _singleRequest(message);
    final error = result.getInfoResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.getInfoResponse;
  }

  // Virtual Selected Parent Blue Score

  Future<Int64> getVirtualSelectedParentBlueScore() async {
    final message = QDAGMessage(
      getVirtualSelectedParentBlueScoreRequest: GetVirtualSelectedParentBlueScoreRequestMessage(),
    );

    final result = await _singleRequest(message);
    final error = result.getVirtualSelectedParentBlueScoreResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.getVirtualSelectedParentBlueScoreResponse.blueScore;
  }

  /// The state of the chain whenever it changes, once a second at most.
  Stream<DagInfoChangedNotificationMessage> notifyDagInfoChanged() {
    final message = QDAGMessage(
      notifyDagInfoChangedRequest: NotifyDagInfoChangedRequestMessage(),
    );

    return _streamRequest(message).map((event) {
      final error = event.notifyDagInfoChangedResponse.error;
      if (error.message.isNotEmpty) {
        throw RpcException(error);
      }
      return event;
    }).where((event) => event.hasDagInfoChangedNotification()).map(
          (event) => event.dagInfoChangedNotification,
        );
  }

  Future<RpcBlock> getBlockByHash(
    String hash, {
    bool includeTransactions = true,
  }) async {
    final message = QDAGMessage(
      getBlockRequest: GetBlockRequestMessage(
        hash: hash,
        includeTransactions: includeTransactions,
      ),
    );

    final result = await _singleRequest(message);
    final error = result.getBlockResponse.error;
    if (error.message.isNotEmpty) {
      throw RpcException(error);
    }

    return result.getBlockResponse.block;
  }
}
