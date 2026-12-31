// This is a generated file - do not edit.
//
// Generated from messages.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'messages.pb.dart' as $0;

export 'messages.pb.dart';

@$pb.GrpcServiceName('protowire.P2P')
class P2PClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  P2PClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseStream<$0.QDAGMessage> messageStream(
    $async.Stream<$0.QDAGMessage> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$messageStream, request, options: options);
  }

  // method descriptors

  static final _$messageStream =
      $grpc.ClientMethod<$0.QDAGMessage, $0.QDAGMessage>(
          '/protowire.P2P/MessageStream',
          ($0.QDAGMessage value) => value.writeToBuffer(),
          $0.QDAGMessage.fromBuffer);
}

@$pb.GrpcServiceName('protowire.P2P')
abstract class P2PServiceBase extends $grpc.Service {
  $core.String get $name => 'protowire.P2P';

  P2PServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.QDAGMessage, $0.QDAGMessage>(
        'MessageStream',
        messageStream,
        true,
        true,
        ($core.List<$core.int> value) => $0.QDAGMessage.fromBuffer(value),
        ($0.QDAGMessage value) => value.writeToBuffer()));
  }

  $async.Stream<$0.QDAGMessage> messageStream(
      $grpc.ServiceCall call, $async.Stream<$0.QDAGMessage> request);
}

@$pb.GrpcServiceName('protowire.RPC')
class RPCClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  RPCClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseStream<$0.QDAGMessage> messageStream(
    $async.Stream<$0.QDAGMessage> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$messageStream, request, options: options);
  }

  // method descriptors

  static final _$messageStream =
      $grpc.ClientMethod<$0.QDAGMessage, $0.QDAGMessage>(
          '/protowire.RPC/MessageStream',
          ($0.QDAGMessage value) => value.writeToBuffer(),
          $0.QDAGMessage.fromBuffer);
}

@$pb.GrpcServiceName('protowire.RPC')
abstract class RPCServiceBase extends $grpc.Service {
  $core.String get $name => 'protowire.RPC';

  RPCServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.QDAGMessage, $0.QDAGMessage>(
        'MessageStream',
        messageStream,
        true,
        true,
        ($core.List<$core.int> value) => $0.QDAGMessage.fromBuffer(value),
        ($0.QDAGMessage value) => value.writeToBuffer()));
  }

  $async.Stream<$0.QDAGMessage> messageStream(
      $grpc.ServiceCall call, $async.Stream<$0.QDAGMessage> request);
}
