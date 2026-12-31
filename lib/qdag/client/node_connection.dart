import 'dart:async';
import 'dart:typed_data';

import 'package:grpc/grpc.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../grpc/messages.pbgrpc.dart';

/// A browser cannot open the gRPC stream a node speaks.
const _isBrowser = bool.fromEnvironment('dart.library.js_interop');

/// Whether [url] is reached through the web bridge (bridge/ in this
/// repository) and not directly.
bool usesBridge(String url) => _isBrowser || url.contains('://');

/// The WebSocket address for [url], which may lack its scheme.
Uri bridgeUri(String url, {required bool isSecure}) {
  final uri = Uri.parse(
    url.contains('://') ? url : '${isSecure ? 'wss' : 'ws'}://$url',
  );
  return switch (uri.scheme) {
    'https' => uri.replace(scheme: 'wss'),
    'http' => uri.replace(scheme: 'ws'),
    _ => uri,
  };
}

class NodeConnectionException implements Exception {
  final String message;

  const NodeConnectionException(this.message);

  @override
  String toString() => message;
}

/// Where a client sends its messages.
abstract interface class NodeConnection {
  /// Sends [message] on a stream of its own once listened to, and gives
  /// everything the node answers there. Cancelling ends the stream.
  Stream<QDAGMessage> send(QDAGMessage message);

  /// Closes once the open streams have ended.
  Future<void> shutdown();

  /// Closes at once.
  Future<void> terminate();
}

class GrpcConnection implements NodeConnection {
  final ClientChannel channel;
  late final _rpc = RPCClient(channel);

  GrpcConnection(this.channel);

  @override
  Stream<QDAGMessage> send(QDAGMessage message) {
    final request = StreamController<QDAGMessage>();
    late final StreamSubscription<QDAGMessage> response;
    late final StreamController<QDAGMessage> controller;
    controller = StreamController(
      onListen: () {
        response = _rpc
            .messageStream(request.stream)
            .listen(
              controller.add,
              onError: controller.addError,
              onDone: controller.close,
            );
        request.add(message);
      },
      onPause: () => response.pause(),
      onResume: () => response.resume(),
      onCancel: () {
        // The node ends a stream whose requests end, so not before this.
        request.close();
        return response.cancel();
      },
    );
    return controller.stream;
  }

  @override
  Future<void> shutdown() => channel.shutdown();

  @override
  Future<void> terminate() => channel.terminate();
}

/// Carries all streams over one WebSocket to the bridge. Every message starts
/// with its stream's number (4 bytes, big endian) and its kind; bridge/bridge.go
/// has the other side.
class BridgeConnection implements NodeConnection {
  static const _data = 0;
  static const _end = 1;
  static const _headerSize = 5;

  final Uri uri;
  final Duration connectTimeout;

  WebSocketChannel? _socket;
  final _streams = <int, StreamController<QDAGMessage>>{};
  int _lastId = 0;
  bool _closed = false;

  BridgeConnection(
    this.uri, {
    this.connectTimeout = const Duration(seconds: 20),
  });

  @override
  Stream<QDAGMessage> send(QDAGMessage message) {
    int? id;
    late final StreamController<QDAGMessage> controller;
    controller = StreamController(
      onListen: () {
        if (_closed) {
          controller.addError(
            const NodeConnectionException('The connection is closed'),
          );
          controller.close();
          return;
        }
        id = _lastId = (_lastId + 1) & 0xffffffff;
        _streams[id!] = controller;
        _write(id!, _data, message.writeToBuffer());
      },
      onCancel: () {
        // Unless the bridge ended it already.
        if (_streams.remove(id) != null) {
          _write(id!, _end, const []);
          _closeWhenDone();
        }
      },
    );
    return controller.stream;
  }

  void _write(int id, int kind, List<int> message) {
    final frame = Uint8List(_headerSize + message.length);
    ByteData.sublistView(frame).setUint32(0, id);
    frame[4] = kind;
    frame.setAll(_headerSize, message);
    // It keeps what is sent before it has connected.
    (_socket ??= _connect()).sink.add(frame);
  }

  WebSocketChannel _connect() {
    final socket = WebSocketChannel.connect(uri);
    void lost(String reason) {
      if (identical(_socket, socket)) {
        _lost(reason);
      }
    }

    // Failures arrive in the stream as well.
    socket.ready
        .timeout(
          connectTimeout,
          onTimeout: () => lost('No answer from the web bridge at $uri'),
        )
        .ignore();
    socket.stream.listen(
      _receive,
      onError: (Object e) => lost(
        'Could not connect to the web bridge at $uri. A browser needs one to '
        'reach a node.',
      ),
      onDone: () => lost('The connection to the web bridge was lost'),
    );
    return socket;
  }

  void _receive(dynamic frame) {
    if (frame is! Uint8List || frame.length < _headerSize) {
      _lost('$uri is not a web bridge');
      return;
    }
    final id = ByteData.sublistView(frame).getUint32(0);
    // The answer may have been on its way when the stream was cancelled.
    final controller = _streams[id];
    if (controller == null) {
      return;
    }
    if (frame[4] == _data) {
      try {
        controller.add(
          QDAGMessage.fromBuffer(Uint8List.sublistView(frame, _headerSize)),
        );
      } catch (e, st) {
        controller.addError(e, st);
      }
      return;
    }
    _streams.remove(id);
    final reason = String.fromCharCodes(frame, _headerSize);
    if (reason.isNotEmpty) {
      controller.addError(NodeConnectionException(reason));
    }
    controller.close();
    _closeWhenDone();
  }

  /// Ends every stream. The next one connects again.
  void _lost(String reason) {
    _socket?.sink.close();
    _socket = null;
    final streams = _streams.values.toList();
    _streams.clear();
    for (final controller in streams) {
      controller.addError(NodeConnectionException(reason));
      controller.close();
    }
  }

  void _closeWhenDone() {
    if (_closed && _streams.isEmpty) {
      _socket?.sink.close();
      _socket = null;
    }
  }

  @override
  Future<void> shutdown() async {
    _closed = true;
    _closeWhenDone();
  }

  @override
  Future<void> terminate() async {
    _closed = true;
    _lost('The connection is closed');
  }
}
