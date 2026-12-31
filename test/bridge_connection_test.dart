import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/node_settings/node_types.dart';
import 'package:quantumdag_mobile/qdag/client/node_connection.dart';
import 'package:quantumdag_mobile/qdag/grpc/messages.pb.dart';
import 'package:quantumdag_mobile/qdag/grpc/rpc.pb.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';

typedef _Frame = ({int id, int kind, List<int> message});

/// The other side of the WebSocket, scripted by each test.
class _Bridge {
  final HttpServer server;
  final sockets = <WebSocket>[];
  final frames = StreamController<_Frame>();
  final closed = Completer<void>();
  late final received = StreamIterator(frames.stream);

  _Bridge(this.server) {
    server.listen((request) async {
      final socket = await WebSocketTransformer.upgrade(request);
      sockets.add(socket);
      socket.listen(
        (data) {
          final frame = data as Uint8List;
          frames.add((
            id: ByteData.sublistView(frame).getUint32(0),
            kind: frame[4],
            message: frame.sublist(5),
          ));
        },
        onDone: () {
          if (!closed.isCompleted) closed.complete();
        },
      );
    });
  }

  static Future<_Bridge> start() async =>
      _Bridge(await HttpServer.bind('127.0.0.1', 0));

  Uri get uri => Uri.parse('ws://127.0.0.1:${server.port}/rpc/testnet');

  Future<_Frame> next() async {
    expect(
      await received.moveNext().timeout(const Duration(seconds: 10)),
      true,
    );
    return received.current;
  }

  void send(int id, int kind, List<int> message) => sockets.last.add([
    ...(ByteData(4)..setUint32(0, id)).buffer.asUint8List(),
    kind,
    ...message,
  ]);
}

List<int> _network(String name) => QDAGMessage(
  getCurrentNetworkResponse: GetCurrentNetworkResponseMessage(
    currentNetwork: name,
  ),
).writeToBuffer();

void main() {
  late _Bridge bridge;
  late QdagClient client;

  setUp(() async {
    bridge = await _Bridge.start();
    client = QdagClient.url('${bridge.uri}');
  });
  tearDown(() async {
    await client.terminate();
    await bridge.server.close(force: true);
  });

  test('answers reach the request they belong to, in any order', () async {
    final first = client.getCurrentNetwork();
    final second = client.getCurrentNetwork();
    final a = await bridge.next();
    final b = await bridge.next();
    expect(
      QDAGMessage.fromBuffer(a.message).hasGetCurrentNetworkRequest(),
      true,
    );
    expect(a.id, isNot(b.id));
    bridge.send(b.id, 0, _network('second'));
    bridge.send(a.id, 0, _network('first'));
    expect(await first, 'first');
    expect(await second, 'second');
    // Both streams are ended, over the same connection.
    expect({(await bridge.next()), (await bridge.next())}.map((f) => f.kind), [
      1,
      1,
    ]);
    expect(bridge.sockets, hasLength(1));
  });

  test('notifications keep coming until cancelled', () async {
    final scores = <int>[];
    final two = Completer<void>();
    final subscription = client.notifyDagInfoChanged().listen((info) {
      scores.add(info.virtualSelectedParentBlueScore.toInt());
      if (scores.length == 2) two.complete();
    });
    final request = await bridge.next();
    bridge.send(
      request.id,
      0,
      QDAGMessage(
        notifyDagInfoChangedResponse: NotifyDagInfoChangedResponseMessage(),
      ).writeToBuffer(),
    );
    for (final score in [5, 6]) {
      final info = QDAGMessage(
        dagInfoChangedNotification: DagInfoChangedNotificationMessage(
          virtualSelectedParentBlueScore: Int64(score),
        ),
      );
      bridge.send(request.id, 0, info.writeToBuffer());
    }
    await two.future.timeout(const Duration(seconds: 10));
    expect(scores, [5, 6]);
    await subscription.cancel();
    final end = await bridge.next();
    expect((end.id, end.kind), (request.id, 1));
  });

  test('a refused request says why', () async {
    final result = client.getCurrentNetwork();
    bridge.send((await bridge.next()).id, 1, 'no such request'.codeUnits);
    await expectLater(
      result,
      throwsA(predicate((e) => '$e' == 'no such request')),
    );
  });

  test(
    'a lost connection fails what is open, and the next request reconnects',
    () async {
      final lost = client.getCurrentNetwork();
      await bridge.next();
      final failed = expectLater(lost, throwsA(isA<NodeConnectionException>()));
      await bridge.sockets.single.close();
      await failed;

      final again = client.getCurrentNetwork();
      bridge.send((await bridge.next()).id, 0, _network('back'));
      expect(await again, 'back');
      expect(bridge.sockets, hasLength(2));
    },
  );

  test('closing lets open requests finish', () async {
    final result = client.getCurrentNetwork();
    final request = await bridge.next();
    await client.close();
    bridge.send(request.id, 0, _network('done'));
    expect(await result, 'done');
    await bridge.closed.future.timeout(const Duration(seconds: 10));
    await expectLater(
      client.getCurrentNetwork(),
      throwsA(isA<NodeConnectionException>()),
    );
  });

  test('an unreachable bridge fails', () async {
    final uri = bridge.uri;
    await bridge.server.close(force: true);
    await expectLater(
      QdagClient.url('$uri').getCurrentNetwork(),
      throwsA(isA<NodeConnectionException>()),
    );
  });

  test('addresses', () {
    expect('${bridgeUri('a.example:1', isSecure: true)}', 'wss://a.example:1');
    expect('${bridgeUri('a.example:1', isSecure: false)}', 'ws://a.example:1');
    expect(
      '${bridgeUri('https://a.example/rpc/testnet', isSecure: false)}',
      'wss://a.example/rpc/testnet',
    );
    expect(usesBridge('hoosat.fi:44412'), false);

    // The app tries a secure connection first, but the scheme decides.
    bool padlock(String url) => ActiveNodeConfig(
          config: testnetNodeConfig
              .copyWith(id: 'own', urls: [url], isSecure: true),
        ).isSecure;
    expect(padlock('ws://localhost:8099/rpc/testnet'), false);
    expect(padlock('wss://a.example/rpc/testnet'), true);
    expect(padlock('a.example:44412'), true);

    String own(String page, [String bridge = '']) => bridgeForNetwork(
      QdagNetwork.testnet,
      page: Uri.parse(page),
      bridge: bridge,
    );
    expect(own('http://localhost:8099/#/'), 'ws://localhost:8099/rpc/testnet');
    expect(
      own('https://a.example/wallet/?x=1#/'),
      'wss://a.example/wallet/rpc/testnet',
    );
    expect(
      own('https://a.example/', 'https://b.example/'),
      'wss://b.example/rpc/testnet',
    );
  });
}
