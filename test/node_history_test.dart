import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/grpc/rpc.pb.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/transactions/node_history_state.dart';

RpcTransactionEntry _entry(String id, {bool mempool = false}) =>
    RpcTransactionEntry(
      isInMempool: mempool,
      acceptingBlockHash: mempool ? '' : 'accepting',
      acceptingBlockBlueScore: Int64(mempool ? 0 : 50),
      transaction: RpcTransaction(
        inputs: [
          RpcTransactionInput(
            previousOutpoint: RpcOutpoint(transactionId: 'parent', index: 1),
          ),
          RpcTransactionInput(
            previousOutpoint: RpcOutpoint(transactionId: 'pruned', index: 0),
          ),
        ],
        outputs: [
          RpcTransactionOutput(
            amount: Int64(7),
            verboseData: RpcTransactionOutputVerboseData(
              scriptPublicKeyAddress: 'receiver',
            ),
          ),
        ],
        verboseData: RpcTransactionVerboseData(
          transactionId: id,
          blockTime: Int64(1000),
          blockHash: 'block',
        ),
      ),
      spentCoins: [
        RpcSpentCoin(address: 'sender', utxoEntry: RpcUtxoEntry(amount: Int64(9))),
        RpcSpentCoin(),
      ],
    );

/// Answers from [pages], each named by the start hash that asks for it. The
/// block a page starts at has the blue score its name says.
class _PagedClient extends VoidQdagClient {
  final Map<String, (List<RpcTransactionEntry>, String)> pages;
  final requests = <String>[];

  _PagedClient(this.pages);

  @override
  Future<GetTransactionsResponseMessage> getTransactions({
    Iterable<String> transactionIds = const [],
    Iterable<String> addresses = const [],
    String startHash = '',
    int limit = 0,
  }) async {
    requests.add(startHash);
    final (entries, next) = pages[startHash]!;
    return GetTransactionsResponseMessage(
      entries: entries,
      nextStartHash: next,
    );
  }

  @override
  Future<RpcBlock> getBlockByHash(
    String hash, {
    bool includeTransactions = true,
  }) async =>
      RpcBlock(
        verboseData: RpcBlockVerboseData(blueScore: Int64.parseInt(hash)),
      );
}

void main() {
  _PagedClient threePages() => _PagedClient({
        '': ([_entry('new'), _entry('pending', mempool: true)], '300'),
        '300': ([], '100'),
        '100': ([_entry('old')], ''),
      });

  Future<List<String>> walk(_PagedClient client, {int? downTo}) async => [
        await for (final page
            in NodeHistory(client).walk(['receiver'], downTo: downTo))
          for (final tx in page) tx.transactionId,
      ];

  test('an entry of the node becomes a transaction with its spent coins', () {
    final tx = apiTransactionFromEntry(_entry('id'));
    expect(tx.isAccepted, isTrue);
    expect(tx.acceptingBlockBlueScore, 50);
    expect(tx.inputs.first.previousOutpointAddress, 'sender');
    expect(tx.inputs.first.previousOutpointAmount, 9);
    expect(tx.inputs.last.previousOutpointAddress, isNull);
    expect(tx.addresses, ['receiver', 'sender']);
    expect(apiTransactionFromEntry(_entry('id', mempool: true)).isAccepted,
        isFalse);
  });

  test('a search goes on through empty pages to the pruning point', () async {
    final client = threePages();
    expect(await walk(client), ['new', 'pending', 'old']);
    expect(client.requests, ['', '300', '100']);
  });

  test('a search stops below the blue score it was read to', () async {
    final client = threePages();
    expect(await walk(client, downTo: 200), ['new', 'pending']);
    expect(client.requests, ['', '300']);
  });

  test('a node that does not answer is not an empty history', () {
    expect(
      NodeHistory(VoidQdagClient()).walk(['receiver']).toList(),
      throwsStateError,
    );
  });

  test('the next search covers a reorganization, or everything after a reset',
      () {
    const address = 'quantumdagtest:qqabcdefghijklmnopqrstuvwxyz';
    final state = NodeHistoryState.empty.withRead([address], 5000);
    expect(state.covers(address), isTrue);
    expect(state.covers('quantumdagtest:another-address-of-the-wallet'), isFalse);
    expect(state.resumeBlueScore(9000), 5000 - NodeHistoryState.reorgMargin);
    expect(state.resumeBlueScore(10), isNull);
  });
}
