import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/grpc/rpc.pb.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';

import 'support/qdag_vectors.dart';
import 'support/tx_json.dart';

class _NoSigner implements SignerBase {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

/// A node whose answer to the first submit is lost.
class _LossyClient extends VoidQdagClient {
  bool inMempool = false;
  String? resubmitError;
  int submits = 0;

  @override
  Future<String> submitTransaction(
    RpcTransaction transaction, {
    bool allowOrphan = false,
  }) async {
    submits++;
    if (submits == 1) {
      throw TimeoutException('lost');
    }
    if (resubmitError case final message?) {
      throw RpcException(RPCError(message: message));
    }
    return 'resubmitted';
  }

  @override
  Future<MempoolEntry> getMempoolEntry({
    required String txId,
    bool includeOrphanPool = true,
    bool filterTransactionPool = true,
  }) async {
    if (!inMempool) {
      throw RpcException(RPCError(message: 'not found'));
    }
    return MempoolEntry();
  }
}

void main() {
  final tx = txFromHarnessJson(qdagVectors['signedTx']);
  final txId = qdagVectors['signedTxId'] as String;

  WalletService service(QdagClient client) =>
      WalletService(signer: _NoSigner(), client: client);

  test('a lost answer for a transaction in the mempool is a send', () async {
    final client = _LossyClient()..inMempool = true;
    expect(await service(client).submitTransaction(tx), txId);
    expect(client.submits, 1);
  });

  test('a lost answer is followed by one more submit', () async {
    final client = _LossyClient();
    expect(await service(client).submitTransaction(tx), 'resubmitted');
  });

  test('a resubmit the node already has is a send', () async {
    final client = _LossyClient()
      ..resubmitError = 'transaction $txId is already in the mempool';
    expect(await service(client).submitTransaction(tx), txId);
  });

  test('otherwise the lost answer is the error', () async {
    final client = _LossyClient()..resubmitError = 'some other rejection';
    expect(service(client).submitTransaction(tx),
        throwsA(isA<TimeoutException>()));
  });
}
