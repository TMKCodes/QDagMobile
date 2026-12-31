// This is a generated file - do not edit.
//
// Generated from p2p.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class RequestAddressesMessage extends $pb.GeneratedMessage {
  factory RequestAddressesMessage({
    $core.bool? includeAllSubnetworks,
    SubnetworkId? subnetworkId,
  }) {
    final result = create();
    if (includeAllSubnetworks != null)
      result.includeAllSubnetworks = includeAllSubnetworks;
    if (subnetworkId != null) result.subnetworkId = subnetworkId;
    return result;
  }

  RequestAddressesMessage._();

  factory RequestAddressesMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestAddressesMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestAddressesMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'includeAllSubnetworks',
        protoName: 'includeAllSubnetworks')
    ..aOM<SubnetworkId>(2, _omitFieldNames ? '' : 'subnetworkId',
        protoName: 'subnetworkId', subBuilder: SubnetworkId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestAddressesMessage clone() =>
      RequestAddressesMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestAddressesMessage copyWith(
          void Function(RequestAddressesMessage) updates) =>
      super.copyWith((message) => updates(message as RequestAddressesMessage))
          as RequestAddressesMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestAddressesMessage create() => RequestAddressesMessage._();
  @$core.override
  RequestAddressesMessage createEmptyInstance() => create();
  static $pb.PbList<RequestAddressesMessage> createRepeated() =>
      $pb.PbList<RequestAddressesMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestAddressesMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestAddressesMessage>(create);
  static RequestAddressesMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeAllSubnetworks => $_getBF(0);
  @$pb.TagNumber(1)
  set includeAllSubnetworks($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeAllSubnetworks() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeAllSubnetworks() => $_clearField(1);

  @$pb.TagNumber(2)
  SubnetworkId get subnetworkId => $_getN(1);
  @$pb.TagNumber(2)
  set subnetworkId(SubnetworkId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSubnetworkId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubnetworkId() => $_clearField(2);
  @$pb.TagNumber(2)
  SubnetworkId ensureSubnetworkId() => $_ensure(1);
}

class AddressesMessage extends $pb.GeneratedMessage {
  factory AddressesMessage({
    $core.Iterable<NetAddress>? addressList,
  }) {
    final result = create();
    if (addressList != null) result.addressList.addAll(addressList);
    return result;
  }

  AddressesMessage._();

  factory AddressesMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AddressesMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddressesMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<NetAddress>(
        1, _omitFieldNames ? '' : 'addressList', $pb.PbFieldType.PM,
        protoName: 'addressList', subBuilder: NetAddress.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddressesMessage clone() => AddressesMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddressesMessage copyWith(void Function(AddressesMessage) updates) =>
      super.copyWith((message) => updates(message as AddressesMessage))
          as AddressesMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddressesMessage create() => AddressesMessage._();
  @$core.override
  AddressesMessage createEmptyInstance() => create();
  static $pb.PbList<AddressesMessage> createRepeated() =>
      $pb.PbList<AddressesMessage>();
  @$core.pragma('dart2js:noInline')
  static AddressesMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddressesMessage>(create);
  static AddressesMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<NetAddress> get addressList => $_getList(0);
}

class NetAddress extends $pb.GeneratedMessage {
  factory NetAddress({
    $fixnum.Int64? timestamp,
    $core.List<$core.int>? ip,
    $core.int? port,
  }) {
    final result = create();
    if (timestamp != null) result.timestamp = timestamp;
    if (ip != null) result.ip = ip;
    if (port != null) result.port = port;
    return result;
  }

  NetAddress._();

  factory NetAddress.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NetAddress.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NetAddress',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'timestamp')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'ip', $pb.PbFieldType.OY)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'port', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NetAddress clone() => NetAddress()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NetAddress copyWith(void Function(NetAddress) updates) =>
      super.copyWith((message) => updates(message as NetAddress)) as NetAddress;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NetAddress create() => NetAddress._();
  @$core.override
  NetAddress createEmptyInstance() => create();
  static $pb.PbList<NetAddress> createRepeated() => $pb.PbList<NetAddress>();
  @$core.pragma('dart2js:noInline')
  static NetAddress getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NetAddress>(create);
  static NetAddress? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get timestamp => $_getI64(0);
  @$pb.TagNumber(1)
  set timestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimestamp() => $_clearField(1);

  @$pb.TagNumber(3)
  $core.List<$core.int> get ip => $_getN(1);
  @$pb.TagNumber(3)
  set ip($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(3)
  $core.bool hasIp() => $_has(1);
  @$pb.TagNumber(3)
  void clearIp() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get port => $_getIZ(2);
  @$pb.TagNumber(4)
  set port($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(4)
  $core.bool hasPort() => $_has(2);
  @$pb.TagNumber(4)
  void clearPort() => $_clearField(4);
}

class SubnetworkId extends $pb.GeneratedMessage {
  factory SubnetworkId({
    $core.List<$core.int>? bytes,
  }) {
    final result = create();
    if (bytes != null) result.bytes = bytes;
    return result;
  }

  SubnetworkId._();

  factory SubnetworkId.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SubnetworkId.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubnetworkId',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'bytes', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubnetworkId clone() => SubnetworkId()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubnetworkId copyWith(void Function(SubnetworkId) updates) =>
      super.copyWith((message) => updates(message as SubnetworkId))
          as SubnetworkId;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubnetworkId create() => SubnetworkId._();
  @$core.override
  SubnetworkId createEmptyInstance() => create();
  static $pb.PbList<SubnetworkId> createRepeated() =>
      $pb.PbList<SubnetworkId>();
  @$core.pragma('dart2js:noInline')
  static SubnetworkId getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubnetworkId>(create);
  static SubnetworkId? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get bytes => $_getN(0);
  @$pb.TagNumber(1)
  set bytes($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBytes() => $_has(0);
  @$pb.TagNumber(1)
  void clearBytes() => $_clearField(1);
}

class TransactionMessage extends $pb.GeneratedMessage {
  factory TransactionMessage({
    $core.int? version,
    $core.Iterable<TransactionInput>? inputs,
    $core.Iterable<TransactionOutput>? outputs,
    $fixnum.Int64? lockTime,
    SubnetworkId? subnetworkId,
    $fixnum.Int64? gas,
    $core.List<$core.int>? payload,
  }) {
    final result = create();
    if (version != null) result.version = version;
    if (inputs != null) result.inputs.addAll(inputs);
    if (outputs != null) result.outputs.addAll(outputs);
    if (lockTime != null) result.lockTime = lockTime;
    if (subnetworkId != null) result.subnetworkId = subnetworkId;
    if (gas != null) result.gas = gas;
    if (payload != null) result.payload = payload;
    return result;
  }

  TransactionMessage._();

  factory TransactionMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TransactionMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransactionMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU3)
    ..pc<TransactionInput>(
        2, _omitFieldNames ? '' : 'inputs', $pb.PbFieldType.PM,
        subBuilder: TransactionInput.create)
    ..pc<TransactionOutput>(
        3, _omitFieldNames ? '' : 'outputs', $pb.PbFieldType.PM,
        subBuilder: TransactionOutput.create)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'lockTime', $pb.PbFieldType.OU6,
        protoName: 'lockTime', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<SubnetworkId>(5, _omitFieldNames ? '' : 'subnetworkId',
        protoName: 'subnetworkId', subBuilder: SubnetworkId.create)
    ..a<$fixnum.Int64>(6, _omitFieldNames ? '' : 'gas', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        8, _omitFieldNames ? '' : 'payload', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionMessage clone() => TransactionMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionMessage copyWith(void Function(TransactionMessage) updates) =>
      super.copyWith((message) => updates(message as TransactionMessage))
          as TransactionMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TransactionMessage create() => TransactionMessage._();
  @$core.override
  TransactionMessage createEmptyInstance() => create();
  static $pb.PbList<TransactionMessage> createRepeated() =>
      $pb.PbList<TransactionMessage>();
  @$core.pragma('dart2js:noInline')
  static TransactionMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TransactionMessage>(create);
  static TransactionMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get version => $_getIZ(0);
  @$pb.TagNumber(1)
  set version($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<TransactionInput> get inputs => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<TransactionOutput> get outputs => $_getList(2);

  @$pb.TagNumber(4)
  $fixnum.Int64 get lockTime => $_getI64(3);
  @$pb.TagNumber(4)
  set lockTime($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLockTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearLockTime() => $_clearField(4);

  @$pb.TagNumber(5)
  SubnetworkId get subnetworkId => $_getN(4);
  @$pb.TagNumber(5)
  set subnetworkId(SubnetworkId value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSubnetworkId() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubnetworkId() => $_clearField(5);
  @$pb.TagNumber(5)
  SubnetworkId ensureSubnetworkId() => $_ensure(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get gas => $_getI64(5);
  @$pb.TagNumber(6)
  set gas($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGas() => $_has(5);
  @$pb.TagNumber(6)
  void clearGas() => $_clearField(6);

  @$pb.TagNumber(8)
  $core.List<$core.int> get payload => $_getN(6);
  @$pb.TagNumber(8)
  set payload($core.List<$core.int> value) => $_setBytes(6, value);
  @$pb.TagNumber(8)
  $core.bool hasPayload() => $_has(6);
  @$pb.TagNumber(8)
  void clearPayload() => $_clearField(8);
}

class TransactionInput extends $pb.GeneratedMessage {
  factory TransactionInput({
    Outpoint? previousOutpoint,
    $core.List<$core.int>? signatureScript,
    $fixnum.Int64? sequence,
    $core.int? sigOpCount,
  }) {
    final result = create();
    if (previousOutpoint != null) result.previousOutpoint = previousOutpoint;
    if (signatureScript != null) result.signatureScript = signatureScript;
    if (sequence != null) result.sequence = sequence;
    if (sigOpCount != null) result.sigOpCount = sigOpCount;
    return result;
  }

  TransactionInput._();

  factory TransactionInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TransactionInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransactionInput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Outpoint>(1, _omitFieldNames ? '' : 'previousOutpoint',
        protoName: 'previousOutpoint', subBuilder: Outpoint.create)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'signatureScript', $pb.PbFieldType.OY,
        protoName: 'signatureScript')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'sequence', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'sigOpCount', $pb.PbFieldType.OU3,
        protoName: 'sigOpCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionInput clone() => TransactionInput()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionInput copyWith(void Function(TransactionInput) updates) =>
      super.copyWith((message) => updates(message as TransactionInput))
          as TransactionInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TransactionInput create() => TransactionInput._();
  @$core.override
  TransactionInput createEmptyInstance() => create();
  static $pb.PbList<TransactionInput> createRepeated() =>
      $pb.PbList<TransactionInput>();
  @$core.pragma('dart2js:noInline')
  static TransactionInput getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TransactionInput>(create);
  static TransactionInput? _defaultInstance;

  @$pb.TagNumber(1)
  Outpoint get previousOutpoint => $_getN(0);
  @$pb.TagNumber(1)
  set previousOutpoint(Outpoint value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPreviousOutpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreviousOutpoint() => $_clearField(1);
  @$pb.TagNumber(1)
  Outpoint ensurePreviousOutpoint() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.List<$core.int> get signatureScript => $_getN(1);
  @$pb.TagNumber(2)
  set signatureScript($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSignatureScript() => $_has(1);
  @$pb.TagNumber(2)
  void clearSignatureScript() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get sequence => $_getI64(2);
  @$pb.TagNumber(3)
  set sequence($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSequence() => $_has(2);
  @$pb.TagNumber(3)
  void clearSequence() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get sigOpCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set sigOpCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSigOpCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearSigOpCount() => $_clearField(4);
}

class Outpoint extends $pb.GeneratedMessage {
  factory Outpoint({
    TransactionId? transactionId,
    $core.int? index,
  }) {
    final result = create();
    if (transactionId != null) result.transactionId = transactionId;
    if (index != null) result.index = index;
    return result;
  }

  Outpoint._();

  factory Outpoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Outpoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Outpoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<TransactionId>(1, _omitFieldNames ? '' : 'transactionId',
        protoName: 'transactionId', subBuilder: TransactionId.create)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'index', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Outpoint clone() => Outpoint()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Outpoint copyWith(void Function(Outpoint) updates) =>
      super.copyWith((message) => updates(message as Outpoint)) as Outpoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Outpoint create() => Outpoint._();
  @$core.override
  Outpoint createEmptyInstance() => create();
  static $pb.PbList<Outpoint> createRepeated() => $pb.PbList<Outpoint>();
  @$core.pragma('dart2js:noInline')
  static Outpoint getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Outpoint>(create);
  static Outpoint? _defaultInstance;

  @$pb.TagNumber(1)
  TransactionId get transactionId => $_getN(0);
  @$pb.TagNumber(1)
  set transactionId(TransactionId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTransactionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransactionId() => $_clearField(1);
  @$pb.TagNumber(1)
  TransactionId ensureTransactionId() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get index => $_getIZ(1);
  @$pb.TagNumber(2)
  set index($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIndex() => $_has(1);
  @$pb.TagNumber(2)
  void clearIndex() => $_clearField(2);
}

class TransactionId extends $pb.GeneratedMessage {
  factory TransactionId({
    $core.List<$core.int>? bytes,
  }) {
    final result = create();
    if (bytes != null) result.bytes = bytes;
    return result;
  }

  TransactionId._();

  factory TransactionId.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TransactionId.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransactionId',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'bytes', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionId clone() => TransactionId()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionId copyWith(void Function(TransactionId) updates) =>
      super.copyWith((message) => updates(message as TransactionId))
          as TransactionId;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TransactionId create() => TransactionId._();
  @$core.override
  TransactionId createEmptyInstance() => create();
  static $pb.PbList<TransactionId> createRepeated() =>
      $pb.PbList<TransactionId>();
  @$core.pragma('dart2js:noInline')
  static TransactionId getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TransactionId>(create);
  static TransactionId? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get bytes => $_getN(0);
  @$pb.TagNumber(1)
  set bytes($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBytes() => $_has(0);
  @$pb.TagNumber(1)
  void clearBytes() => $_clearField(1);
}

class ScriptPublicKey extends $pb.GeneratedMessage {
  factory ScriptPublicKey({
    $core.List<$core.int>? script,
    $core.int? version,
  }) {
    final result = create();
    if (script != null) result.script = script;
    if (version != null) result.version = version;
    return result;
  }

  ScriptPublicKey._();

  factory ScriptPublicKey.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ScriptPublicKey.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScriptPublicKey',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'script', $pb.PbFieldType.OY)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScriptPublicKey clone() => ScriptPublicKey()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScriptPublicKey copyWith(void Function(ScriptPublicKey) updates) =>
      super.copyWith((message) => updates(message as ScriptPublicKey))
          as ScriptPublicKey;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ScriptPublicKey create() => ScriptPublicKey._();
  @$core.override
  ScriptPublicKey createEmptyInstance() => create();
  static $pb.PbList<ScriptPublicKey> createRepeated() =>
      $pb.PbList<ScriptPublicKey>();
  @$core.pragma('dart2js:noInline')
  static ScriptPublicKey getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ScriptPublicKey>(create);
  static ScriptPublicKey? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get script => $_getN(0);
  @$pb.TagNumber(1)
  set script($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScript() => $_has(0);
  @$pb.TagNumber(1)
  void clearScript() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get version => $_getIZ(1);
  @$pb.TagNumber(2)
  set version($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);
}

class TransactionOutput extends $pb.GeneratedMessage {
  factory TransactionOutput({
    $fixnum.Int64? value,
    ScriptPublicKey? scriptPublicKey,
  }) {
    final result = create();
    if (value != null) result.value = value;
    if (scriptPublicKey != null) result.scriptPublicKey = scriptPublicKey;
    return result;
  }

  TransactionOutput._();

  factory TransactionOutput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TransactionOutput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransactionOutput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'value', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<ScriptPublicKey>(2, _omitFieldNames ? '' : 'scriptPublicKey',
        protoName: 'scriptPublicKey', subBuilder: ScriptPublicKey.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionOutput clone() => TransactionOutput()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionOutput copyWith(void Function(TransactionOutput) updates) =>
      super.copyWith((message) => updates(message as TransactionOutput))
          as TransactionOutput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TransactionOutput create() => TransactionOutput._();
  @$core.override
  TransactionOutput createEmptyInstance() => create();
  static $pb.PbList<TransactionOutput> createRepeated() =>
      $pb.PbList<TransactionOutput>();
  @$core.pragma('dart2js:noInline')
  static TransactionOutput getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TransactionOutput>(create);
  static TransactionOutput? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get value => $_getI64(0);
  @$pb.TagNumber(1)
  set value($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearValue() => $_clearField(1);

  @$pb.TagNumber(2)
  ScriptPublicKey get scriptPublicKey => $_getN(1);
  @$pb.TagNumber(2)
  set scriptPublicKey(ScriptPublicKey value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScriptPublicKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearScriptPublicKey() => $_clearField(2);
  @$pb.TagNumber(2)
  ScriptPublicKey ensureScriptPublicKey() => $_ensure(1);
}

class BlockMessage extends $pb.GeneratedMessage {
  factory BlockMessage({
    BlockHeader? header,
    $core.Iterable<TransactionMessage>? transactions,
    $core.String? powHash,
  }) {
    final result = create();
    if (header != null) result.header = header;
    if (transactions != null) result.transactions.addAll(transactions);
    if (powHash != null) result.powHash = powHash;
    return result;
  }

  BlockMessage._();

  factory BlockMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BlockMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlockMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<BlockHeader>(1, _omitFieldNames ? '' : 'header',
        subBuilder: BlockHeader.create)
    ..pc<TransactionMessage>(
        2, _omitFieldNames ? '' : 'transactions', $pb.PbFieldType.PM,
        subBuilder: TransactionMessage.create)
    ..aOS(3, _omitFieldNames ? '' : 'powHash', protoName: 'powHash')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockMessage clone() => BlockMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockMessage copyWith(void Function(BlockMessage) updates) =>
      super.copyWith((message) => updates(message as BlockMessage))
          as BlockMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BlockMessage create() => BlockMessage._();
  @$core.override
  BlockMessage createEmptyInstance() => create();
  static $pb.PbList<BlockMessage> createRepeated() =>
      $pb.PbList<BlockMessage>();
  @$core.pragma('dart2js:noInline')
  static BlockMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlockMessage>(create);
  static BlockMessage? _defaultInstance;

  @$pb.TagNumber(1)
  BlockHeader get header => $_getN(0);
  @$pb.TagNumber(1)
  set header(BlockHeader value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHeader() => $_has(0);
  @$pb.TagNumber(1)
  void clearHeader() => $_clearField(1);
  @$pb.TagNumber(1)
  BlockHeader ensureHeader() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<TransactionMessage> get transactions => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get powHash => $_getSZ(2);
  @$pb.TagNumber(3)
  set powHash($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPowHash() => $_has(2);
  @$pb.TagNumber(3)
  void clearPowHash() => $_clearField(3);
}

class BlockHeader extends $pb.GeneratedMessage {
  factory BlockHeader({
    $core.int? version,
    Hash? hashMerkleRoot,
    Hash? acceptedIdMerkleRoot,
    Hash? utxoCommitment,
    $fixnum.Int64? timestamp,
    $core.int? bits,
    $fixnum.Int64? nonce,
    $fixnum.Int64? daaScore,
    $core.List<$core.int>? blueWork,
    $core.Iterable<BlockLevelParents>? parents,
    $fixnum.Int64? blueScore,
    Hash? pruningPoint,
  }) {
    final result = create();
    if (version != null) result.version = version;
    if (hashMerkleRoot != null) result.hashMerkleRoot = hashMerkleRoot;
    if (acceptedIdMerkleRoot != null)
      result.acceptedIdMerkleRoot = acceptedIdMerkleRoot;
    if (utxoCommitment != null) result.utxoCommitment = utxoCommitment;
    if (timestamp != null) result.timestamp = timestamp;
    if (bits != null) result.bits = bits;
    if (nonce != null) result.nonce = nonce;
    if (daaScore != null) result.daaScore = daaScore;
    if (blueWork != null) result.blueWork = blueWork;
    if (parents != null) result.parents.addAll(parents);
    if (blueScore != null) result.blueScore = blueScore;
    if (pruningPoint != null) result.pruningPoint = pruningPoint;
    return result;
  }

  BlockHeader._();

  factory BlockHeader.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BlockHeader.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlockHeader',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU3)
    ..aOM<Hash>(3, _omitFieldNames ? '' : 'hashMerkleRoot',
        protoName: 'hashMerkleRoot', subBuilder: Hash.create)
    ..aOM<Hash>(4, _omitFieldNames ? '' : 'acceptedIdMerkleRoot',
        protoName: 'acceptedIdMerkleRoot', subBuilder: Hash.create)
    ..aOM<Hash>(5, _omitFieldNames ? '' : 'utxoCommitment',
        protoName: 'utxoCommitment', subBuilder: Hash.create)
    ..aInt64(6, _omitFieldNames ? '' : 'timestamp')
    ..a<$core.int>(7, _omitFieldNames ? '' : 'bits', $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(8, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'daaScore', $pb.PbFieldType.OU6,
        protoName: 'daaScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        10, _omitFieldNames ? '' : 'blueWork', $pb.PbFieldType.OY,
        protoName: 'blueWork')
    ..pc<BlockLevelParents>(
        12, _omitFieldNames ? '' : 'parents', $pb.PbFieldType.PM,
        subBuilder: BlockLevelParents.create)
    ..a<$fixnum.Int64>(
        13, _omitFieldNames ? '' : 'blueScore', $pb.PbFieldType.OU6,
        protoName: 'blueScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<Hash>(14, _omitFieldNames ? '' : 'pruningPoint',
        protoName: 'pruningPoint', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockHeader clone() => BlockHeader()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockHeader copyWith(void Function(BlockHeader) updates) =>
      super.copyWith((message) => updates(message as BlockHeader))
          as BlockHeader;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BlockHeader create() => BlockHeader._();
  @$core.override
  BlockHeader createEmptyInstance() => create();
  static $pb.PbList<BlockHeader> createRepeated() => $pb.PbList<BlockHeader>();
  @$core.pragma('dart2js:noInline')
  static BlockHeader getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlockHeader>(create);
  static BlockHeader? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get version => $_getIZ(0);
  @$pb.TagNumber(1)
  set version($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(3)
  Hash get hashMerkleRoot => $_getN(1);
  @$pb.TagNumber(3)
  set hashMerkleRoot(Hash value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasHashMerkleRoot() => $_has(1);
  @$pb.TagNumber(3)
  void clearHashMerkleRoot() => $_clearField(3);
  @$pb.TagNumber(3)
  Hash ensureHashMerkleRoot() => $_ensure(1);

  @$pb.TagNumber(4)
  Hash get acceptedIdMerkleRoot => $_getN(2);
  @$pb.TagNumber(4)
  set acceptedIdMerkleRoot(Hash value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAcceptedIdMerkleRoot() => $_has(2);
  @$pb.TagNumber(4)
  void clearAcceptedIdMerkleRoot() => $_clearField(4);
  @$pb.TagNumber(4)
  Hash ensureAcceptedIdMerkleRoot() => $_ensure(2);

  @$pb.TagNumber(5)
  Hash get utxoCommitment => $_getN(3);
  @$pb.TagNumber(5)
  set utxoCommitment(Hash value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasUtxoCommitment() => $_has(3);
  @$pb.TagNumber(5)
  void clearUtxoCommitment() => $_clearField(5);
  @$pb.TagNumber(5)
  Hash ensureUtxoCommitment() => $_ensure(3);

  @$pb.TagNumber(6)
  $fixnum.Int64 get timestamp => $_getI64(4);
  @$pb.TagNumber(6)
  set timestamp($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(6)
  $core.bool hasTimestamp() => $_has(4);
  @$pb.TagNumber(6)
  void clearTimestamp() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get bits => $_getIZ(5);
  @$pb.TagNumber(7)
  set bits($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(7)
  $core.bool hasBits() => $_has(5);
  @$pb.TagNumber(7)
  void clearBits() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get nonce => $_getI64(6);
  @$pb.TagNumber(8)
  set nonce($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(8)
  $core.bool hasNonce() => $_has(6);
  @$pb.TagNumber(8)
  void clearNonce() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get daaScore => $_getI64(7);
  @$pb.TagNumber(9)
  set daaScore($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(9)
  $core.bool hasDaaScore() => $_has(7);
  @$pb.TagNumber(9)
  void clearDaaScore() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.List<$core.int> get blueWork => $_getN(8);
  @$pb.TagNumber(10)
  set blueWork($core.List<$core.int> value) => $_setBytes(8, value);
  @$pb.TagNumber(10)
  $core.bool hasBlueWork() => $_has(8);
  @$pb.TagNumber(10)
  void clearBlueWork() => $_clearField(10);

  @$pb.TagNumber(12)
  $pb.PbList<BlockLevelParents> get parents => $_getList(9);

  @$pb.TagNumber(13)
  $fixnum.Int64 get blueScore => $_getI64(10);
  @$pb.TagNumber(13)
  set blueScore($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(13)
  $core.bool hasBlueScore() => $_has(10);
  @$pb.TagNumber(13)
  void clearBlueScore() => $_clearField(13);

  @$pb.TagNumber(14)
  Hash get pruningPoint => $_getN(11);
  @$pb.TagNumber(14)
  set pruningPoint(Hash value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasPruningPoint() => $_has(11);
  @$pb.TagNumber(14)
  void clearPruningPoint() => $_clearField(14);
  @$pb.TagNumber(14)
  Hash ensurePruningPoint() => $_ensure(11);
}

class BlockLevelParents extends $pb.GeneratedMessage {
  factory BlockLevelParents({
    $core.Iterable<Hash>? parentHashes,
  }) {
    final result = create();
    if (parentHashes != null) result.parentHashes.addAll(parentHashes);
    return result;
  }

  BlockLevelParents._();

  factory BlockLevelParents.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BlockLevelParents.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlockLevelParents',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<Hash>(1, _omitFieldNames ? '' : 'parentHashes', $pb.PbFieldType.PM,
        protoName: 'parentHashes', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockLevelParents clone() => BlockLevelParents()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockLevelParents copyWith(void Function(BlockLevelParents) updates) =>
      super.copyWith((message) => updates(message as BlockLevelParents))
          as BlockLevelParents;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BlockLevelParents create() => BlockLevelParents._();
  @$core.override
  BlockLevelParents createEmptyInstance() => create();
  static $pb.PbList<BlockLevelParents> createRepeated() =>
      $pb.PbList<BlockLevelParents>();
  @$core.pragma('dart2js:noInline')
  static BlockLevelParents getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlockLevelParents>(create);
  static BlockLevelParents? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Hash> get parentHashes => $_getList(0);
}

class Hash extends $pb.GeneratedMessage {
  factory Hash({
    $core.List<$core.int>? bytes,
  }) {
    final result = create();
    if (bytes != null) result.bytes = bytes;
    return result;
  }

  Hash._();

  factory Hash.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Hash.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Hash',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'bytes', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Hash clone() => Hash()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Hash copyWith(void Function(Hash) updates) =>
      super.copyWith((message) => updates(message as Hash)) as Hash;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Hash create() => Hash._();
  @$core.override
  Hash createEmptyInstance() => create();
  static $pb.PbList<Hash> createRepeated() => $pb.PbList<Hash>();
  @$core.pragma('dart2js:noInline')
  static Hash getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Hash>(create);
  static Hash? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get bytes => $_getN(0);
  @$pb.TagNumber(1)
  set bytes($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBytes() => $_has(0);
  @$pb.TagNumber(1)
  void clearBytes() => $_clearField(1);
}

class RequestBlockLocatorMessage extends $pb.GeneratedMessage {
  factory RequestBlockLocatorMessage({
    Hash? highHash,
    $core.int? limit,
  }) {
    final result = create();
    if (highHash != null) result.highHash = highHash;
    if (limit != null) result.limit = limit;
    return result;
  }

  RequestBlockLocatorMessage._();

  factory RequestBlockLocatorMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestBlockLocatorMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestBlockLocatorMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'highHash',
        protoName: 'highHash', subBuilder: Hash.create)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestBlockLocatorMessage clone() =>
      RequestBlockLocatorMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestBlockLocatorMessage copyWith(
          void Function(RequestBlockLocatorMessage) updates) =>
      super.copyWith(
              (message) => updates(message as RequestBlockLocatorMessage))
          as RequestBlockLocatorMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestBlockLocatorMessage create() => RequestBlockLocatorMessage._();
  @$core.override
  RequestBlockLocatorMessage createEmptyInstance() => create();
  static $pb.PbList<RequestBlockLocatorMessage> createRepeated() =>
      $pb.PbList<RequestBlockLocatorMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestBlockLocatorMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestBlockLocatorMessage>(create);
  static RequestBlockLocatorMessage? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get highHash => $_getN(0);
  @$pb.TagNumber(1)
  set highHash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHighHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHighHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensureHighHash() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get limit => $_getIZ(1);
  @$pb.TagNumber(2)
  set limit($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimit() => $_clearField(2);
}

class BlockLocatorMessage extends $pb.GeneratedMessage {
  factory BlockLocatorMessage({
    $core.Iterable<Hash>? hashes,
  }) {
    final result = create();
    if (hashes != null) result.hashes.addAll(hashes);
    return result;
  }

  BlockLocatorMessage._();

  factory BlockLocatorMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BlockLocatorMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlockLocatorMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<Hash>(1, _omitFieldNames ? '' : 'hashes', $pb.PbFieldType.PM,
        subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockLocatorMessage clone() => BlockLocatorMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockLocatorMessage copyWith(void Function(BlockLocatorMessage) updates) =>
      super.copyWith((message) => updates(message as BlockLocatorMessage))
          as BlockLocatorMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BlockLocatorMessage create() => BlockLocatorMessage._();
  @$core.override
  BlockLocatorMessage createEmptyInstance() => create();
  static $pb.PbList<BlockLocatorMessage> createRepeated() =>
      $pb.PbList<BlockLocatorMessage>();
  @$core.pragma('dart2js:noInline')
  static BlockLocatorMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlockLocatorMessage>(create);
  static BlockLocatorMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Hash> get hashes => $_getList(0);
}

class RequestHeadersMessage extends $pb.GeneratedMessage {
  factory RequestHeadersMessage({
    Hash? lowHash,
    Hash? highHash,
  }) {
    final result = create();
    if (lowHash != null) result.lowHash = lowHash;
    if (highHash != null) result.highHash = highHash;
    return result;
  }

  RequestHeadersMessage._();

  factory RequestHeadersMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestHeadersMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestHeadersMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'lowHash',
        protoName: 'lowHash', subBuilder: Hash.create)
    ..aOM<Hash>(2, _omitFieldNames ? '' : 'highHash',
        protoName: 'highHash', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestHeadersMessage clone() =>
      RequestHeadersMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestHeadersMessage copyWith(
          void Function(RequestHeadersMessage) updates) =>
      super.copyWith((message) => updates(message as RequestHeadersMessage))
          as RequestHeadersMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestHeadersMessage create() => RequestHeadersMessage._();
  @$core.override
  RequestHeadersMessage createEmptyInstance() => create();
  static $pb.PbList<RequestHeadersMessage> createRepeated() =>
      $pb.PbList<RequestHeadersMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestHeadersMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestHeadersMessage>(create);
  static RequestHeadersMessage? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get lowHash => $_getN(0);
  @$pb.TagNumber(1)
  set lowHash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLowHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearLowHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensureLowHash() => $_ensure(0);

  @$pb.TagNumber(2)
  Hash get highHash => $_getN(1);
  @$pb.TagNumber(2)
  set highHash(Hash value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHighHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearHighHash() => $_clearField(2);
  @$pb.TagNumber(2)
  Hash ensureHighHash() => $_ensure(1);
}

class RequestNextHeadersMessage extends $pb.GeneratedMessage {
  factory RequestNextHeadersMessage() => create();

  RequestNextHeadersMessage._();

  factory RequestNextHeadersMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestNextHeadersMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestNextHeadersMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestNextHeadersMessage clone() =>
      RequestNextHeadersMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestNextHeadersMessage copyWith(
          void Function(RequestNextHeadersMessage) updates) =>
      super.copyWith((message) => updates(message as RequestNextHeadersMessage))
          as RequestNextHeadersMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestNextHeadersMessage create() => RequestNextHeadersMessage._();
  @$core.override
  RequestNextHeadersMessage createEmptyInstance() => create();
  static $pb.PbList<RequestNextHeadersMessage> createRepeated() =>
      $pb.PbList<RequestNextHeadersMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestNextHeadersMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestNextHeadersMessage>(create);
  static RequestNextHeadersMessage? _defaultInstance;
}

class DoneHeadersMessage extends $pb.GeneratedMessage {
  factory DoneHeadersMessage() => create();

  DoneHeadersMessage._();

  factory DoneHeadersMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DoneHeadersMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DoneHeadersMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DoneHeadersMessage clone() => DoneHeadersMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DoneHeadersMessage copyWith(void Function(DoneHeadersMessage) updates) =>
      super.copyWith((message) => updates(message as DoneHeadersMessage))
          as DoneHeadersMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DoneHeadersMessage create() => DoneHeadersMessage._();
  @$core.override
  DoneHeadersMessage createEmptyInstance() => create();
  static $pb.PbList<DoneHeadersMessage> createRepeated() =>
      $pb.PbList<DoneHeadersMessage>();
  @$core.pragma('dart2js:noInline')
  static DoneHeadersMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DoneHeadersMessage>(create);
  static DoneHeadersMessage? _defaultInstance;
}

class RequestRelayBlocksMessage extends $pb.GeneratedMessage {
  factory RequestRelayBlocksMessage({
    $core.Iterable<Hash>? hashes,
  }) {
    final result = create();
    if (hashes != null) result.hashes.addAll(hashes);
    return result;
  }

  RequestRelayBlocksMessage._();

  factory RequestRelayBlocksMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestRelayBlocksMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestRelayBlocksMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<Hash>(1, _omitFieldNames ? '' : 'hashes', $pb.PbFieldType.PM,
        subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestRelayBlocksMessage clone() =>
      RequestRelayBlocksMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestRelayBlocksMessage copyWith(
          void Function(RequestRelayBlocksMessage) updates) =>
      super.copyWith((message) => updates(message as RequestRelayBlocksMessage))
          as RequestRelayBlocksMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestRelayBlocksMessage create() => RequestRelayBlocksMessage._();
  @$core.override
  RequestRelayBlocksMessage createEmptyInstance() => create();
  static $pb.PbList<RequestRelayBlocksMessage> createRepeated() =>
      $pb.PbList<RequestRelayBlocksMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestRelayBlocksMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestRelayBlocksMessage>(create);
  static RequestRelayBlocksMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Hash> get hashes => $_getList(0);
}

class RequestTransactionsMessage extends $pb.GeneratedMessage {
  factory RequestTransactionsMessage({
    $core.Iterable<TransactionId>? ids,
  }) {
    final result = create();
    if (ids != null) result.ids.addAll(ids);
    return result;
  }

  RequestTransactionsMessage._();

  factory RequestTransactionsMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestTransactionsMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestTransactionsMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<TransactionId>(1, _omitFieldNames ? '' : 'ids', $pb.PbFieldType.PM,
        subBuilder: TransactionId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestTransactionsMessage clone() =>
      RequestTransactionsMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestTransactionsMessage copyWith(
          void Function(RequestTransactionsMessage) updates) =>
      super.copyWith(
              (message) => updates(message as RequestTransactionsMessage))
          as RequestTransactionsMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestTransactionsMessage create() => RequestTransactionsMessage._();
  @$core.override
  RequestTransactionsMessage createEmptyInstance() => create();
  static $pb.PbList<RequestTransactionsMessage> createRepeated() =>
      $pb.PbList<RequestTransactionsMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestTransactionsMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestTransactionsMessage>(create);
  static RequestTransactionsMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TransactionId> get ids => $_getList(0);
}

class TransactionNotFoundMessage extends $pb.GeneratedMessage {
  factory TransactionNotFoundMessage({
    TransactionId? id,
  }) {
    final result = create();
    if (id != null) result.id = id;
    return result;
  }

  TransactionNotFoundMessage._();

  factory TransactionNotFoundMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TransactionNotFoundMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TransactionNotFoundMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<TransactionId>(1, _omitFieldNames ? '' : 'id',
        subBuilder: TransactionId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionNotFoundMessage clone() =>
      TransactionNotFoundMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TransactionNotFoundMessage copyWith(
          void Function(TransactionNotFoundMessage) updates) =>
      super.copyWith(
              (message) => updates(message as TransactionNotFoundMessage))
          as TransactionNotFoundMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TransactionNotFoundMessage create() => TransactionNotFoundMessage._();
  @$core.override
  TransactionNotFoundMessage createEmptyInstance() => create();
  static $pb.PbList<TransactionNotFoundMessage> createRepeated() =>
      $pb.PbList<TransactionNotFoundMessage>();
  @$core.pragma('dart2js:noInline')
  static TransactionNotFoundMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TransactionNotFoundMessage>(create);
  static TransactionNotFoundMessage? _defaultInstance;

  @$pb.TagNumber(1)
  TransactionId get id => $_getN(0);
  @$pb.TagNumber(1)
  set id(TransactionId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);
  @$pb.TagNumber(1)
  TransactionId ensureId() => $_ensure(0);
}

class InvRelayBlockMessage extends $pb.GeneratedMessage {
  factory InvRelayBlockMessage({
    Hash? hash,
  }) {
    final result = create();
    if (hash != null) result.hash = hash;
    return result;
  }

  InvRelayBlockMessage._();

  factory InvRelayBlockMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InvRelayBlockMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InvRelayBlockMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'hash', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvRelayBlockMessage clone() =>
      InvRelayBlockMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvRelayBlockMessage copyWith(void Function(InvRelayBlockMessage) updates) =>
      super.copyWith((message) => updates(message as InvRelayBlockMessage))
          as InvRelayBlockMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InvRelayBlockMessage create() => InvRelayBlockMessage._();
  @$core.override
  InvRelayBlockMessage createEmptyInstance() => create();
  static $pb.PbList<InvRelayBlockMessage> createRepeated() =>
      $pb.PbList<InvRelayBlockMessage>();
  @$core.pragma('dart2js:noInline')
  static InvRelayBlockMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InvRelayBlockMessage>(create);
  static InvRelayBlockMessage? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get hash => $_getN(0);
  @$pb.TagNumber(1)
  set hash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensureHash() => $_ensure(0);
}

class InvTransactionsMessage extends $pb.GeneratedMessage {
  factory InvTransactionsMessage({
    $core.Iterable<TransactionId>? ids,
  }) {
    final result = create();
    if (ids != null) result.ids.addAll(ids);
    return result;
  }

  InvTransactionsMessage._();

  factory InvTransactionsMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InvTransactionsMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InvTransactionsMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<TransactionId>(1, _omitFieldNames ? '' : 'ids', $pb.PbFieldType.PM,
        subBuilder: TransactionId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvTransactionsMessage clone() =>
      InvTransactionsMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InvTransactionsMessage copyWith(
          void Function(InvTransactionsMessage) updates) =>
      super.copyWith((message) => updates(message as InvTransactionsMessage))
          as InvTransactionsMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InvTransactionsMessage create() => InvTransactionsMessage._();
  @$core.override
  InvTransactionsMessage createEmptyInstance() => create();
  static $pb.PbList<InvTransactionsMessage> createRepeated() =>
      $pb.PbList<InvTransactionsMessage>();
  @$core.pragma('dart2js:noInline')
  static InvTransactionsMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InvTransactionsMessage>(create);
  static InvTransactionsMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TransactionId> get ids => $_getList(0);
}

class PingMessage extends $pb.GeneratedMessage {
  factory PingMessage({
    $fixnum.Int64? nonce,
  }) {
    final result = create();
    if (nonce != null) result.nonce = nonce;
    return result;
  }

  PingMessage._();

  factory PingMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PingMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PingMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PingMessage clone() => PingMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PingMessage copyWith(void Function(PingMessage) updates) =>
      super.copyWith((message) => updates(message as PingMessage))
          as PingMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PingMessage create() => PingMessage._();
  @$core.override
  PingMessage createEmptyInstance() => create();
  static $pb.PbList<PingMessage> createRepeated() => $pb.PbList<PingMessage>();
  @$core.pragma('dart2js:noInline')
  static PingMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PingMessage>(create);
  static PingMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get nonce => $_getI64(0);
  @$pb.TagNumber(1)
  set nonce($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);
}

class PongMessage extends $pb.GeneratedMessage {
  factory PongMessage({
    $fixnum.Int64? nonce,
  }) {
    final result = create();
    if (nonce != null) result.nonce = nonce;
    return result;
  }

  PongMessage._();

  factory PongMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PongMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PongMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PongMessage clone() => PongMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PongMessage copyWith(void Function(PongMessage) updates) =>
      super.copyWith((message) => updates(message as PongMessage))
          as PongMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PongMessage create() => PongMessage._();
  @$core.override
  PongMessage createEmptyInstance() => create();
  static $pb.PbList<PongMessage> createRepeated() => $pb.PbList<PongMessage>();
  @$core.pragma('dart2js:noInline')
  static PongMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PongMessage>(create);
  static PongMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get nonce => $_getI64(0);
  @$pb.TagNumber(1)
  set nonce($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);
}

class VerackMessage extends $pb.GeneratedMessage {
  factory VerackMessage() => create();

  VerackMessage._();

  factory VerackMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VerackMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VerackMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerackMessage clone() => VerackMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VerackMessage copyWith(void Function(VerackMessage) updates) =>
      super.copyWith((message) => updates(message as VerackMessage))
          as VerackMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VerackMessage create() => VerackMessage._();
  @$core.override
  VerackMessage createEmptyInstance() => create();
  static $pb.PbList<VerackMessage> createRepeated() =>
      $pb.PbList<VerackMessage>();
  @$core.pragma('dart2js:noInline')
  static VerackMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VerackMessage>(create);
  static VerackMessage? _defaultInstance;
}

class VersionMessage extends $pb.GeneratedMessage {
  factory VersionMessage({
    $core.int? protocolVersion,
    $fixnum.Int64? services,
    $fixnum.Int64? timestamp,
    NetAddress? address,
    $core.List<$core.int>? id,
    $core.String? userAgent,
    $core.bool? disableRelayTx,
    SubnetworkId? subnetworkId,
    $core.String? network,
  }) {
    final result = create();
    if (protocolVersion != null) result.protocolVersion = protocolVersion;
    if (services != null) result.services = services;
    if (timestamp != null) result.timestamp = timestamp;
    if (address != null) result.address = address;
    if (id != null) result.id = id;
    if (userAgent != null) result.userAgent = userAgent;
    if (disableRelayTx != null) result.disableRelayTx = disableRelayTx;
    if (subnetworkId != null) result.subnetworkId = subnetworkId;
    if (network != null) result.network = network;
    return result;
  }

  VersionMessage._();

  factory VersionMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VersionMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VersionMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.int>(
        1, _omitFieldNames ? '' : 'protocolVersion', $pb.PbFieldType.OU3,
        protoName: 'protocolVersion')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'services', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(3, _omitFieldNames ? '' : 'timestamp')
    ..aOM<NetAddress>(4, _omitFieldNames ? '' : 'address',
        subBuilder: NetAddress.create)
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OY)
    ..aOS(6, _omitFieldNames ? '' : 'userAgent', protoName: 'userAgent')
    ..aOB(8, _omitFieldNames ? '' : 'disableRelayTx',
        protoName: 'disableRelayTx')
    ..aOM<SubnetworkId>(9, _omitFieldNames ? '' : 'subnetworkId',
        protoName: 'subnetworkId', subBuilder: SubnetworkId.create)
    ..aOS(10, _omitFieldNames ? '' : 'network')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VersionMessage clone() => VersionMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VersionMessage copyWith(void Function(VersionMessage) updates) =>
      super.copyWith((message) => updates(message as VersionMessage))
          as VersionMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VersionMessage create() => VersionMessage._();
  @$core.override
  VersionMessage createEmptyInstance() => create();
  static $pb.PbList<VersionMessage> createRepeated() =>
      $pb.PbList<VersionMessage>();
  @$core.pragma('dart2js:noInline')
  static VersionMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<VersionMessage>(create);
  static VersionMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get protocolVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set protocolVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocolVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocolVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get services => $_getI64(1);
  @$pb.TagNumber(2)
  set services($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasServices() => $_has(1);
  @$pb.TagNumber(2)
  void clearServices() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get timestamp => $_getI64(2);
  @$pb.TagNumber(3)
  set timestamp($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimestamp() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimestamp() => $_clearField(3);

  @$pb.TagNumber(4)
  NetAddress get address => $_getN(3);
  @$pb.TagNumber(4)
  set address(NetAddress value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAddress() => $_has(3);
  @$pb.TagNumber(4)
  void clearAddress() => $_clearField(4);
  @$pb.TagNumber(4)
  NetAddress ensureAddress() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.List<$core.int> get id => $_getN(4);
  @$pb.TagNumber(5)
  set id($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasId() => $_has(4);
  @$pb.TagNumber(5)
  void clearId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get userAgent => $_getSZ(5);
  @$pb.TagNumber(6)
  set userAgent($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUserAgent() => $_has(5);
  @$pb.TagNumber(6)
  void clearUserAgent() => $_clearField(6);

  @$pb.TagNumber(8)
  $core.bool get disableRelayTx => $_getBF(6);
  @$pb.TagNumber(8)
  set disableRelayTx($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(8)
  $core.bool hasDisableRelayTx() => $_has(6);
  @$pb.TagNumber(8)
  void clearDisableRelayTx() => $_clearField(8);

  @$pb.TagNumber(9)
  SubnetworkId get subnetworkId => $_getN(7);
  @$pb.TagNumber(9)
  set subnetworkId(SubnetworkId value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasSubnetworkId() => $_has(7);
  @$pb.TagNumber(9)
  void clearSubnetworkId() => $_clearField(9);
  @$pb.TagNumber(9)
  SubnetworkId ensureSubnetworkId() => $_ensure(7);

  @$pb.TagNumber(10)
  $core.String get network => $_getSZ(8);
  @$pb.TagNumber(10)
  set network($core.String value) => $_setString(8, value);
  @$pb.TagNumber(10)
  $core.bool hasNetwork() => $_has(8);
  @$pb.TagNumber(10)
  void clearNetwork() => $_clearField(10);
}

class RejectMessage extends $pb.GeneratedMessage {
  factory RejectMessage({
    $core.String? reason,
  }) {
    final result = create();
    if (reason != null) result.reason = reason;
    return result;
  }

  RejectMessage._();

  factory RejectMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RejectMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RejectMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RejectMessage clone() => RejectMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RejectMessage copyWith(void Function(RejectMessage) updates) =>
      super.copyWith((message) => updates(message as RejectMessage))
          as RejectMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RejectMessage create() => RejectMessage._();
  @$core.override
  RejectMessage createEmptyInstance() => create();
  static $pb.PbList<RejectMessage> createRepeated() =>
      $pb.PbList<RejectMessage>();
  @$core.pragma('dart2js:noInline')
  static RejectMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RejectMessage>(create);
  static RejectMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get reason => $_getSZ(0);
  @$pb.TagNumber(1)
  set reason($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReason() => $_has(0);
  @$pb.TagNumber(1)
  void clearReason() => $_clearField(1);
}

class RequestPruningPointUTXOSetMessage extends $pb.GeneratedMessage {
  factory RequestPruningPointUTXOSetMessage({
    Hash? pruningPointHash,
  }) {
    final result = create();
    if (pruningPointHash != null) result.pruningPointHash = pruningPointHash;
    return result;
  }

  RequestPruningPointUTXOSetMessage._();

  factory RequestPruningPointUTXOSetMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestPruningPointUTXOSetMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestPruningPointUTXOSetMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'pruningPointHash',
        protoName: 'pruningPointHash', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestPruningPointUTXOSetMessage clone() =>
      RequestPruningPointUTXOSetMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestPruningPointUTXOSetMessage copyWith(
          void Function(RequestPruningPointUTXOSetMessage) updates) =>
      super.copyWith((message) =>
              updates(message as RequestPruningPointUTXOSetMessage))
          as RequestPruningPointUTXOSetMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestPruningPointUTXOSetMessage create() =>
      RequestPruningPointUTXOSetMessage._();
  @$core.override
  RequestPruningPointUTXOSetMessage createEmptyInstance() => create();
  static $pb.PbList<RequestPruningPointUTXOSetMessage> createRepeated() =>
      $pb.PbList<RequestPruningPointUTXOSetMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestPruningPointUTXOSetMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestPruningPointUTXOSetMessage>(
          create);
  static RequestPruningPointUTXOSetMessage? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get pruningPointHash => $_getN(0);
  @$pb.TagNumber(1)
  set pruningPointHash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPruningPointHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearPruningPointHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensurePruningPointHash() => $_ensure(0);
}

class PruningPointUtxoSetChunkMessage extends $pb.GeneratedMessage {
  factory PruningPointUtxoSetChunkMessage({
    $core.Iterable<OutpointAndUtxoEntryPair>? outpointAndUtxoEntryPairs,
  }) {
    final result = create();
    if (outpointAndUtxoEntryPairs != null)
      result.outpointAndUtxoEntryPairs.addAll(outpointAndUtxoEntryPairs);
    return result;
  }

  PruningPointUtxoSetChunkMessage._();

  factory PruningPointUtxoSetChunkMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PruningPointUtxoSetChunkMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PruningPointUtxoSetChunkMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<OutpointAndUtxoEntryPair>(1,
        _omitFieldNames ? '' : 'outpointAndUtxoEntryPairs', $pb.PbFieldType.PM,
        protoName: 'outpointAndUtxoEntryPairs',
        subBuilder: OutpointAndUtxoEntryPair.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointUtxoSetChunkMessage clone() =>
      PruningPointUtxoSetChunkMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointUtxoSetChunkMessage copyWith(
          void Function(PruningPointUtxoSetChunkMessage) updates) =>
      super.copyWith(
              (message) => updates(message as PruningPointUtxoSetChunkMessage))
          as PruningPointUtxoSetChunkMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PruningPointUtxoSetChunkMessage create() =>
      PruningPointUtxoSetChunkMessage._();
  @$core.override
  PruningPointUtxoSetChunkMessage createEmptyInstance() => create();
  static $pb.PbList<PruningPointUtxoSetChunkMessage> createRepeated() =>
      $pb.PbList<PruningPointUtxoSetChunkMessage>();
  @$core.pragma('dart2js:noInline')
  static PruningPointUtxoSetChunkMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PruningPointUtxoSetChunkMessage>(
          create);
  static PruningPointUtxoSetChunkMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<OutpointAndUtxoEntryPair> get outpointAndUtxoEntryPairs =>
      $_getList(0);
}

class OutpointAndUtxoEntryPair extends $pb.GeneratedMessage {
  factory OutpointAndUtxoEntryPair({
    Outpoint? outpoint,
    UtxoEntry? utxoEntry,
  }) {
    final result = create();
    if (outpoint != null) result.outpoint = outpoint;
    if (utxoEntry != null) result.utxoEntry = utxoEntry;
    return result;
  }

  OutpointAndUtxoEntryPair._();

  factory OutpointAndUtxoEntryPair.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OutpointAndUtxoEntryPair.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OutpointAndUtxoEntryPair',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Outpoint>(1, _omitFieldNames ? '' : 'outpoint',
        subBuilder: Outpoint.create)
    ..aOM<UtxoEntry>(2, _omitFieldNames ? '' : 'utxoEntry',
        protoName: 'utxoEntry', subBuilder: UtxoEntry.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OutpointAndUtxoEntryPair clone() =>
      OutpointAndUtxoEntryPair()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OutpointAndUtxoEntryPair copyWith(
          void Function(OutpointAndUtxoEntryPair) updates) =>
      super.copyWith((message) => updates(message as OutpointAndUtxoEntryPair))
          as OutpointAndUtxoEntryPair;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OutpointAndUtxoEntryPair create() => OutpointAndUtxoEntryPair._();
  @$core.override
  OutpointAndUtxoEntryPair createEmptyInstance() => create();
  static $pb.PbList<OutpointAndUtxoEntryPair> createRepeated() =>
      $pb.PbList<OutpointAndUtxoEntryPair>();
  @$core.pragma('dart2js:noInline')
  static OutpointAndUtxoEntryPair getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OutpointAndUtxoEntryPair>(create);
  static OutpointAndUtxoEntryPair? _defaultInstance;

  @$pb.TagNumber(1)
  Outpoint get outpoint => $_getN(0);
  @$pb.TagNumber(1)
  set outpoint(Outpoint value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOutpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearOutpoint() => $_clearField(1);
  @$pb.TagNumber(1)
  Outpoint ensureOutpoint() => $_ensure(0);

  @$pb.TagNumber(2)
  UtxoEntry get utxoEntry => $_getN(1);
  @$pb.TagNumber(2)
  set utxoEntry(UtxoEntry value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUtxoEntry() => $_has(1);
  @$pb.TagNumber(2)
  void clearUtxoEntry() => $_clearField(2);
  @$pb.TagNumber(2)
  UtxoEntry ensureUtxoEntry() => $_ensure(1);
}

class UtxoEntry extends $pb.GeneratedMessage {
  factory UtxoEntry({
    $fixnum.Int64? amount,
    ScriptPublicKey? scriptPublicKey,
    $fixnum.Int64? blockDaaScore,
    $core.bool? isCoinbase,
  }) {
    final result = create();
    if (amount != null) result.amount = amount;
    if (scriptPublicKey != null) result.scriptPublicKey = scriptPublicKey;
    if (blockDaaScore != null) result.blockDaaScore = blockDaaScore;
    if (isCoinbase != null) result.isCoinbase = isCoinbase;
    return result;
  }

  UtxoEntry._();

  factory UtxoEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UtxoEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UtxoEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'amount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<ScriptPublicKey>(2, _omitFieldNames ? '' : 'scriptPublicKey',
        protoName: 'scriptPublicKey', subBuilder: ScriptPublicKey.create)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'blockDaaScore', $pb.PbFieldType.OU6,
        protoName: 'blockDaaScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(4, _omitFieldNames ? '' : 'isCoinbase', protoName: 'isCoinbase')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UtxoEntry clone() => UtxoEntry()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UtxoEntry copyWith(void Function(UtxoEntry) updates) =>
      super.copyWith((message) => updates(message as UtxoEntry)) as UtxoEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UtxoEntry create() => UtxoEntry._();
  @$core.override
  UtxoEntry createEmptyInstance() => create();
  static $pb.PbList<UtxoEntry> createRepeated() => $pb.PbList<UtxoEntry>();
  @$core.pragma('dart2js:noInline')
  static UtxoEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UtxoEntry>(create);
  static UtxoEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get amount => $_getI64(0);
  @$pb.TagNumber(1)
  set amount($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAmount() => $_has(0);
  @$pb.TagNumber(1)
  void clearAmount() => $_clearField(1);

  @$pb.TagNumber(2)
  ScriptPublicKey get scriptPublicKey => $_getN(1);
  @$pb.TagNumber(2)
  set scriptPublicKey(ScriptPublicKey value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScriptPublicKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearScriptPublicKey() => $_clearField(2);
  @$pb.TagNumber(2)
  ScriptPublicKey ensureScriptPublicKey() => $_ensure(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get blockDaaScore => $_getI64(2);
  @$pb.TagNumber(3)
  set blockDaaScore($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBlockDaaScore() => $_has(2);
  @$pb.TagNumber(3)
  void clearBlockDaaScore() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isCoinbase => $_getBF(3);
  @$pb.TagNumber(4)
  set isCoinbase($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsCoinbase() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsCoinbase() => $_clearField(4);
}

class RequestNextPruningPointUtxoSetChunkMessage extends $pb.GeneratedMessage {
  factory RequestNextPruningPointUtxoSetChunkMessage() => create();

  RequestNextPruningPointUtxoSetChunkMessage._();

  factory RequestNextPruningPointUtxoSetChunkMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestNextPruningPointUtxoSetChunkMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestNextPruningPointUtxoSetChunkMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestNextPruningPointUtxoSetChunkMessage clone() =>
      RequestNextPruningPointUtxoSetChunkMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestNextPruningPointUtxoSetChunkMessage copyWith(
          void Function(RequestNextPruningPointUtxoSetChunkMessage) updates) =>
      super.copyWith((message) =>
              updates(message as RequestNextPruningPointUtxoSetChunkMessage))
          as RequestNextPruningPointUtxoSetChunkMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestNextPruningPointUtxoSetChunkMessage create() =>
      RequestNextPruningPointUtxoSetChunkMessage._();
  @$core.override
  RequestNextPruningPointUtxoSetChunkMessage createEmptyInstance() => create();
  static $pb.PbList<RequestNextPruningPointUtxoSetChunkMessage>
      createRepeated() =>
          $pb.PbList<RequestNextPruningPointUtxoSetChunkMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestNextPruningPointUtxoSetChunkMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          RequestNextPruningPointUtxoSetChunkMessage>(create);
  static RequestNextPruningPointUtxoSetChunkMessage? _defaultInstance;
}

class DonePruningPointUtxoSetChunksMessage extends $pb.GeneratedMessage {
  factory DonePruningPointUtxoSetChunksMessage() => create();

  DonePruningPointUtxoSetChunksMessage._();

  factory DonePruningPointUtxoSetChunksMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DonePruningPointUtxoSetChunksMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DonePruningPointUtxoSetChunksMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DonePruningPointUtxoSetChunksMessage clone() =>
      DonePruningPointUtxoSetChunksMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DonePruningPointUtxoSetChunksMessage copyWith(
          void Function(DonePruningPointUtxoSetChunksMessage) updates) =>
      super.copyWith((message) =>
              updates(message as DonePruningPointUtxoSetChunksMessage))
          as DonePruningPointUtxoSetChunksMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DonePruningPointUtxoSetChunksMessage create() =>
      DonePruningPointUtxoSetChunksMessage._();
  @$core.override
  DonePruningPointUtxoSetChunksMessage createEmptyInstance() => create();
  static $pb.PbList<DonePruningPointUtxoSetChunksMessage> createRepeated() =>
      $pb.PbList<DonePruningPointUtxoSetChunksMessage>();
  @$core.pragma('dart2js:noInline')
  static DonePruningPointUtxoSetChunksMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          DonePruningPointUtxoSetChunksMessage>(create);
  static DonePruningPointUtxoSetChunksMessage? _defaultInstance;
}

class RequestIBDBlocksMessage extends $pb.GeneratedMessage {
  factory RequestIBDBlocksMessage({
    $core.Iterable<Hash>? hashes,
  }) {
    final result = create();
    if (hashes != null) result.hashes.addAll(hashes);
    return result;
  }

  RequestIBDBlocksMessage._();

  factory RequestIBDBlocksMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestIBDBlocksMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestIBDBlocksMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<Hash>(1, _omitFieldNames ? '' : 'hashes', $pb.PbFieldType.PM,
        subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestIBDBlocksMessage clone() =>
      RequestIBDBlocksMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestIBDBlocksMessage copyWith(
          void Function(RequestIBDBlocksMessage) updates) =>
      super.copyWith((message) => updates(message as RequestIBDBlocksMessage))
          as RequestIBDBlocksMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestIBDBlocksMessage create() => RequestIBDBlocksMessage._();
  @$core.override
  RequestIBDBlocksMessage createEmptyInstance() => create();
  static $pb.PbList<RequestIBDBlocksMessage> createRepeated() =>
      $pb.PbList<RequestIBDBlocksMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestIBDBlocksMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestIBDBlocksMessage>(create);
  static RequestIBDBlocksMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Hash> get hashes => $_getList(0);
}

class UnexpectedPruningPointMessage extends $pb.GeneratedMessage {
  factory UnexpectedPruningPointMessage() => create();

  UnexpectedPruningPointMessage._();

  factory UnexpectedPruningPointMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UnexpectedPruningPointMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnexpectedPruningPointMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnexpectedPruningPointMessage clone() =>
      UnexpectedPruningPointMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnexpectedPruningPointMessage copyWith(
          void Function(UnexpectedPruningPointMessage) updates) =>
      super.copyWith(
              (message) => updates(message as UnexpectedPruningPointMessage))
          as UnexpectedPruningPointMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UnexpectedPruningPointMessage create() =>
      UnexpectedPruningPointMessage._();
  @$core.override
  UnexpectedPruningPointMessage createEmptyInstance() => create();
  static $pb.PbList<UnexpectedPruningPointMessage> createRepeated() =>
      $pb.PbList<UnexpectedPruningPointMessage>();
  @$core.pragma('dart2js:noInline')
  static UnexpectedPruningPointMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnexpectedPruningPointMessage>(create);
  static UnexpectedPruningPointMessage? _defaultInstance;
}

class IbdBlockLocatorMessage extends $pb.GeneratedMessage {
  factory IbdBlockLocatorMessage({
    Hash? targetHash,
    $core.Iterable<Hash>? blockLocatorHashes,
  }) {
    final result = create();
    if (targetHash != null) result.targetHash = targetHash;
    if (blockLocatorHashes != null)
      result.blockLocatorHashes.addAll(blockLocatorHashes);
    return result;
  }

  IbdBlockLocatorMessage._();

  factory IbdBlockLocatorMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory IbdBlockLocatorMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IbdBlockLocatorMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'targetHash',
        protoName: 'targetHash', subBuilder: Hash.create)
    ..pc<Hash>(
        2, _omitFieldNames ? '' : 'blockLocatorHashes', $pb.PbFieldType.PM,
        protoName: 'blockLocatorHashes', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IbdBlockLocatorMessage clone() =>
      IbdBlockLocatorMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IbdBlockLocatorMessage copyWith(
          void Function(IbdBlockLocatorMessage) updates) =>
      super.copyWith((message) => updates(message as IbdBlockLocatorMessage))
          as IbdBlockLocatorMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IbdBlockLocatorMessage create() => IbdBlockLocatorMessage._();
  @$core.override
  IbdBlockLocatorMessage createEmptyInstance() => create();
  static $pb.PbList<IbdBlockLocatorMessage> createRepeated() =>
      $pb.PbList<IbdBlockLocatorMessage>();
  @$core.pragma('dart2js:noInline')
  static IbdBlockLocatorMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IbdBlockLocatorMessage>(create);
  static IbdBlockLocatorMessage? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get targetHash => $_getN(0);
  @$pb.TagNumber(1)
  set targetHash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTargetHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearTargetHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensureTargetHash() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<Hash> get blockLocatorHashes => $_getList(1);
}

class RequestIBDChainBlockLocatorMessage extends $pb.GeneratedMessage {
  factory RequestIBDChainBlockLocatorMessage({
    Hash? lowHash,
    Hash? highHash,
  }) {
    final result = create();
    if (lowHash != null) result.lowHash = lowHash;
    if (highHash != null) result.highHash = highHash;
    return result;
  }

  RequestIBDChainBlockLocatorMessage._();

  factory RequestIBDChainBlockLocatorMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestIBDChainBlockLocatorMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestIBDChainBlockLocatorMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'lowHash',
        protoName: 'lowHash', subBuilder: Hash.create)
    ..aOM<Hash>(2, _omitFieldNames ? '' : 'highHash',
        protoName: 'highHash', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestIBDChainBlockLocatorMessage clone() =>
      RequestIBDChainBlockLocatorMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestIBDChainBlockLocatorMessage copyWith(
          void Function(RequestIBDChainBlockLocatorMessage) updates) =>
      super.copyWith((message) =>
              updates(message as RequestIBDChainBlockLocatorMessage))
          as RequestIBDChainBlockLocatorMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestIBDChainBlockLocatorMessage create() =>
      RequestIBDChainBlockLocatorMessage._();
  @$core.override
  RequestIBDChainBlockLocatorMessage createEmptyInstance() => create();
  static $pb.PbList<RequestIBDChainBlockLocatorMessage> createRepeated() =>
      $pb.PbList<RequestIBDChainBlockLocatorMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestIBDChainBlockLocatorMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestIBDChainBlockLocatorMessage>(
          create);
  static RequestIBDChainBlockLocatorMessage? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get lowHash => $_getN(0);
  @$pb.TagNumber(1)
  set lowHash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLowHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearLowHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensureLowHash() => $_ensure(0);

  @$pb.TagNumber(2)
  Hash get highHash => $_getN(1);
  @$pb.TagNumber(2)
  set highHash(Hash value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHighHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearHighHash() => $_clearField(2);
  @$pb.TagNumber(2)
  Hash ensureHighHash() => $_ensure(1);
}

class IbdChainBlockLocatorMessage extends $pb.GeneratedMessage {
  factory IbdChainBlockLocatorMessage({
    $core.Iterable<Hash>? blockLocatorHashes,
  }) {
    final result = create();
    if (blockLocatorHashes != null)
      result.blockLocatorHashes.addAll(blockLocatorHashes);
    return result;
  }

  IbdChainBlockLocatorMessage._();

  factory IbdChainBlockLocatorMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory IbdChainBlockLocatorMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IbdChainBlockLocatorMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<Hash>(
        1, _omitFieldNames ? '' : 'blockLocatorHashes', $pb.PbFieldType.PM,
        protoName: 'blockLocatorHashes', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IbdChainBlockLocatorMessage clone() =>
      IbdChainBlockLocatorMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IbdChainBlockLocatorMessage copyWith(
          void Function(IbdChainBlockLocatorMessage) updates) =>
      super.copyWith(
              (message) => updates(message as IbdChainBlockLocatorMessage))
          as IbdChainBlockLocatorMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IbdChainBlockLocatorMessage create() =>
      IbdChainBlockLocatorMessage._();
  @$core.override
  IbdChainBlockLocatorMessage createEmptyInstance() => create();
  static $pb.PbList<IbdChainBlockLocatorMessage> createRepeated() =>
      $pb.PbList<IbdChainBlockLocatorMessage>();
  @$core.pragma('dart2js:noInline')
  static IbdChainBlockLocatorMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IbdChainBlockLocatorMessage>(create);
  static IbdChainBlockLocatorMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Hash> get blockLocatorHashes => $_getList(0);
}

class RequestAnticoneMessage extends $pb.GeneratedMessage {
  factory RequestAnticoneMessage({
    Hash? blockHash,
    Hash? contextHash,
  }) {
    final result = create();
    if (blockHash != null) result.blockHash = blockHash;
    if (contextHash != null) result.contextHash = contextHash;
    return result;
  }

  RequestAnticoneMessage._();

  factory RequestAnticoneMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestAnticoneMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestAnticoneMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'blockHash',
        protoName: 'blockHash', subBuilder: Hash.create)
    ..aOM<Hash>(2, _omitFieldNames ? '' : 'contextHash',
        protoName: 'contextHash', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestAnticoneMessage clone() =>
      RequestAnticoneMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestAnticoneMessage copyWith(
          void Function(RequestAnticoneMessage) updates) =>
      super.copyWith((message) => updates(message as RequestAnticoneMessage))
          as RequestAnticoneMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestAnticoneMessage create() => RequestAnticoneMessage._();
  @$core.override
  RequestAnticoneMessage createEmptyInstance() => create();
  static $pb.PbList<RequestAnticoneMessage> createRepeated() =>
      $pb.PbList<RequestAnticoneMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestAnticoneMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestAnticoneMessage>(create);
  static RequestAnticoneMessage? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get blockHash => $_getN(0);
  @$pb.TagNumber(1)
  set blockHash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBlockHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlockHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensureBlockHash() => $_ensure(0);

  @$pb.TagNumber(2)
  Hash get contextHash => $_getN(1);
  @$pb.TagNumber(2)
  set contextHash(Hash value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasContextHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearContextHash() => $_clearField(2);
  @$pb.TagNumber(2)
  Hash ensureContextHash() => $_ensure(1);
}

class IbdBlockLocatorHighestHashMessage extends $pb.GeneratedMessage {
  factory IbdBlockLocatorHighestHashMessage({
    Hash? highestHash,
  }) {
    final result = create();
    if (highestHash != null) result.highestHash = highestHash;
    return result;
  }

  IbdBlockLocatorHighestHashMessage._();

  factory IbdBlockLocatorHighestHashMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory IbdBlockLocatorHighestHashMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IbdBlockLocatorHighestHashMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'highestHash',
        protoName: 'highestHash', subBuilder: Hash.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IbdBlockLocatorHighestHashMessage clone() =>
      IbdBlockLocatorHighestHashMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IbdBlockLocatorHighestHashMessage copyWith(
          void Function(IbdBlockLocatorHighestHashMessage) updates) =>
      super.copyWith((message) =>
              updates(message as IbdBlockLocatorHighestHashMessage))
          as IbdBlockLocatorHighestHashMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IbdBlockLocatorHighestHashMessage create() =>
      IbdBlockLocatorHighestHashMessage._();
  @$core.override
  IbdBlockLocatorHighestHashMessage createEmptyInstance() => create();
  static $pb.PbList<IbdBlockLocatorHighestHashMessage> createRepeated() =>
      $pb.PbList<IbdBlockLocatorHighestHashMessage>();
  @$core.pragma('dart2js:noInline')
  static IbdBlockLocatorHighestHashMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IbdBlockLocatorHighestHashMessage>(
          create);
  static IbdBlockLocatorHighestHashMessage? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get highestHash => $_getN(0);
  @$pb.TagNumber(1)
  set highestHash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHighestHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHighestHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensureHighestHash() => $_ensure(0);
}

class IbdBlockLocatorHighestHashNotFoundMessage extends $pb.GeneratedMessage {
  factory IbdBlockLocatorHighestHashNotFoundMessage() => create();

  IbdBlockLocatorHighestHashNotFoundMessage._();

  factory IbdBlockLocatorHighestHashNotFoundMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory IbdBlockLocatorHighestHashNotFoundMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IbdBlockLocatorHighestHashNotFoundMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IbdBlockLocatorHighestHashNotFoundMessage clone() =>
      IbdBlockLocatorHighestHashNotFoundMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IbdBlockLocatorHighestHashNotFoundMessage copyWith(
          void Function(IbdBlockLocatorHighestHashNotFoundMessage) updates) =>
      super.copyWith((message) =>
              updates(message as IbdBlockLocatorHighestHashNotFoundMessage))
          as IbdBlockLocatorHighestHashNotFoundMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static IbdBlockLocatorHighestHashNotFoundMessage create() =>
      IbdBlockLocatorHighestHashNotFoundMessage._();
  @$core.override
  IbdBlockLocatorHighestHashNotFoundMessage createEmptyInstance() => create();
  static $pb.PbList<IbdBlockLocatorHighestHashNotFoundMessage>
      createRepeated() =>
          $pb.PbList<IbdBlockLocatorHighestHashNotFoundMessage>();
  @$core.pragma('dart2js:noInline')
  static IbdBlockLocatorHighestHashNotFoundMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          IbdBlockLocatorHighestHashNotFoundMessage>(create);
  static IbdBlockLocatorHighestHashNotFoundMessage? _defaultInstance;
}

class BlockHeadersMessage extends $pb.GeneratedMessage {
  factory BlockHeadersMessage({
    $core.Iterable<BlockHeader>? blockHeaders,
  }) {
    final result = create();
    if (blockHeaders != null) result.blockHeaders.addAll(blockHeaders);
    return result;
  }

  BlockHeadersMessage._();

  factory BlockHeadersMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BlockHeadersMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlockHeadersMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<BlockHeader>(
        1, _omitFieldNames ? '' : 'blockHeaders', $pb.PbFieldType.PM,
        protoName: 'blockHeaders', subBuilder: BlockHeader.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockHeadersMessage clone() => BlockHeadersMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockHeadersMessage copyWith(void Function(BlockHeadersMessage) updates) =>
      super.copyWith((message) => updates(message as BlockHeadersMessage))
          as BlockHeadersMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BlockHeadersMessage create() => BlockHeadersMessage._();
  @$core.override
  BlockHeadersMessage createEmptyInstance() => create();
  static $pb.PbList<BlockHeadersMessage> createRepeated() =>
      $pb.PbList<BlockHeadersMessage>();
  @$core.pragma('dart2js:noInline')
  static BlockHeadersMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlockHeadersMessage>(create);
  static BlockHeadersMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BlockHeader> get blockHeaders => $_getList(0);
}

class RequestPruningPointAndItsAnticoneMessage extends $pb.GeneratedMessage {
  factory RequestPruningPointAndItsAnticoneMessage() => create();

  RequestPruningPointAndItsAnticoneMessage._();

  factory RequestPruningPointAndItsAnticoneMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestPruningPointAndItsAnticoneMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestPruningPointAndItsAnticoneMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestPruningPointAndItsAnticoneMessage clone() =>
      RequestPruningPointAndItsAnticoneMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestPruningPointAndItsAnticoneMessage copyWith(
          void Function(RequestPruningPointAndItsAnticoneMessage) updates) =>
      super.copyWith((message) =>
              updates(message as RequestPruningPointAndItsAnticoneMessage))
          as RequestPruningPointAndItsAnticoneMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestPruningPointAndItsAnticoneMessage create() =>
      RequestPruningPointAndItsAnticoneMessage._();
  @$core.override
  RequestPruningPointAndItsAnticoneMessage createEmptyInstance() => create();
  static $pb.PbList<RequestPruningPointAndItsAnticoneMessage>
      createRepeated() =>
          $pb.PbList<RequestPruningPointAndItsAnticoneMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestPruningPointAndItsAnticoneMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          RequestPruningPointAndItsAnticoneMessage>(create);
  static RequestPruningPointAndItsAnticoneMessage? _defaultInstance;
}

class RequestNextPruningPointAndItsAnticoneBlocksMessage
    extends $pb.GeneratedMessage {
  factory RequestNextPruningPointAndItsAnticoneBlocksMessage() => create();

  RequestNextPruningPointAndItsAnticoneBlocksMessage._();

  factory RequestNextPruningPointAndItsAnticoneBlocksMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestNextPruningPointAndItsAnticoneBlocksMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'RequestNextPruningPointAndItsAnticoneBlocksMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestNextPruningPointAndItsAnticoneBlocksMessage clone() =>
      RequestNextPruningPointAndItsAnticoneBlocksMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestNextPruningPointAndItsAnticoneBlocksMessage copyWith(
          void Function(RequestNextPruningPointAndItsAnticoneBlocksMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as RequestNextPruningPointAndItsAnticoneBlocksMessage))
          as RequestNextPruningPointAndItsAnticoneBlocksMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestNextPruningPointAndItsAnticoneBlocksMessage create() =>
      RequestNextPruningPointAndItsAnticoneBlocksMessage._();
  @$core.override
  RequestNextPruningPointAndItsAnticoneBlocksMessage createEmptyInstance() =>
      create();
  static $pb.PbList<RequestNextPruningPointAndItsAnticoneBlocksMessage>
      createRepeated() =>
          $pb.PbList<RequestNextPruningPointAndItsAnticoneBlocksMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestNextPruningPointAndItsAnticoneBlocksMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          RequestNextPruningPointAndItsAnticoneBlocksMessage>(create);
  static RequestNextPruningPointAndItsAnticoneBlocksMessage? _defaultInstance;
}

class BlockWithTrustedDataMessage extends $pb.GeneratedMessage {
  factory BlockWithTrustedDataMessage({
    BlockMessage? block,
    $fixnum.Int64? daaScore,
    $core.Iterable<DaaBlock>? daaWindow,
    $core.Iterable<BlockGhostdagDataHashPair>? ghostdagData,
  }) {
    final result = create();
    if (block != null) result.block = block;
    if (daaScore != null) result.daaScore = daaScore;
    if (daaWindow != null) result.daaWindow.addAll(daaWindow);
    if (ghostdagData != null) result.ghostdagData.addAll(ghostdagData);
    return result;
  }

  BlockWithTrustedDataMessage._();

  factory BlockWithTrustedDataMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BlockWithTrustedDataMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlockWithTrustedDataMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<BlockMessage>(1, _omitFieldNames ? '' : 'block',
        subBuilder: BlockMessage.create)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'daaScore', $pb.PbFieldType.OU6,
        protoName: 'daaScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..pc<DaaBlock>(3, _omitFieldNames ? '' : 'daaWindow', $pb.PbFieldType.PM,
        protoName: 'daaWindow', subBuilder: DaaBlock.create)
    ..pc<BlockGhostdagDataHashPair>(
        4, _omitFieldNames ? '' : 'ghostdagData', $pb.PbFieldType.PM,
        protoName: 'ghostdagData', subBuilder: BlockGhostdagDataHashPair.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockWithTrustedDataMessage clone() =>
      BlockWithTrustedDataMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockWithTrustedDataMessage copyWith(
          void Function(BlockWithTrustedDataMessage) updates) =>
      super.copyWith(
              (message) => updates(message as BlockWithTrustedDataMessage))
          as BlockWithTrustedDataMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BlockWithTrustedDataMessage create() =>
      BlockWithTrustedDataMessage._();
  @$core.override
  BlockWithTrustedDataMessage createEmptyInstance() => create();
  static $pb.PbList<BlockWithTrustedDataMessage> createRepeated() =>
      $pb.PbList<BlockWithTrustedDataMessage>();
  @$core.pragma('dart2js:noInline')
  static BlockWithTrustedDataMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlockWithTrustedDataMessage>(create);
  static BlockWithTrustedDataMessage? _defaultInstance;

  @$pb.TagNumber(1)
  BlockMessage get block => $_getN(0);
  @$pb.TagNumber(1)
  set block(BlockMessage value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBlock() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlock() => $_clearField(1);
  @$pb.TagNumber(1)
  BlockMessage ensureBlock() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get daaScore => $_getI64(1);
  @$pb.TagNumber(2)
  set daaScore($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDaaScore() => $_has(1);
  @$pb.TagNumber(2)
  void clearDaaScore() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<DaaBlock> get daaWindow => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<BlockGhostdagDataHashPair> get ghostdagData => $_getList(3);
}

class DaaBlock extends $pb.GeneratedMessage {
  factory DaaBlock({
    GhostdagData? ghostdagData,
    BlockMessage? block,
  }) {
    final result = create();
    if (ghostdagData != null) result.ghostdagData = ghostdagData;
    if (block != null) result.block = block;
    return result;
  }

  DaaBlock._();

  factory DaaBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DaaBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DaaBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<GhostdagData>(2, _omitFieldNames ? '' : 'ghostdagData',
        protoName: 'ghostdagData', subBuilder: GhostdagData.create)
    ..aOM<BlockMessage>(3, _omitFieldNames ? '' : 'block',
        subBuilder: BlockMessage.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaaBlock clone() => DaaBlock()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaaBlock copyWith(void Function(DaaBlock) updates) =>
      super.copyWith((message) => updates(message as DaaBlock)) as DaaBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DaaBlock create() => DaaBlock._();
  @$core.override
  DaaBlock createEmptyInstance() => create();
  static $pb.PbList<DaaBlock> createRepeated() => $pb.PbList<DaaBlock>();
  @$core.pragma('dart2js:noInline')
  static DaaBlock getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DaaBlock>(create);
  static DaaBlock? _defaultInstance;

  @$pb.TagNumber(2)
  GhostdagData get ghostdagData => $_getN(0);
  @$pb.TagNumber(2)
  set ghostdagData(GhostdagData value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGhostdagData() => $_has(0);
  @$pb.TagNumber(2)
  void clearGhostdagData() => $_clearField(2);
  @$pb.TagNumber(2)
  GhostdagData ensureGhostdagData() => $_ensure(0);

  @$pb.TagNumber(3)
  BlockMessage get block => $_getN(1);
  @$pb.TagNumber(3)
  set block(BlockMessage value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBlock() => $_has(1);
  @$pb.TagNumber(3)
  void clearBlock() => $_clearField(3);
  @$pb.TagNumber(3)
  BlockMessage ensureBlock() => $_ensure(1);
}

class DaaBlockV4 extends $pb.GeneratedMessage {
  factory DaaBlockV4({
    BlockHeader? header,
    GhostdagData? ghostdagData,
  }) {
    final result = create();
    if (header != null) result.header = header;
    if (ghostdagData != null) result.ghostdagData = ghostdagData;
    return result;
  }

  DaaBlockV4._();

  factory DaaBlockV4.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DaaBlockV4.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DaaBlockV4',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<BlockHeader>(1, _omitFieldNames ? '' : 'header',
        subBuilder: BlockHeader.create)
    ..aOM<GhostdagData>(2, _omitFieldNames ? '' : 'ghostdagData',
        protoName: 'ghostdagData', subBuilder: GhostdagData.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaaBlockV4 clone() => DaaBlockV4()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DaaBlockV4 copyWith(void Function(DaaBlockV4) updates) =>
      super.copyWith((message) => updates(message as DaaBlockV4)) as DaaBlockV4;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DaaBlockV4 create() => DaaBlockV4._();
  @$core.override
  DaaBlockV4 createEmptyInstance() => create();
  static $pb.PbList<DaaBlockV4> createRepeated() => $pb.PbList<DaaBlockV4>();
  @$core.pragma('dart2js:noInline')
  static DaaBlockV4 getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DaaBlockV4>(create);
  static DaaBlockV4? _defaultInstance;

  @$pb.TagNumber(1)
  BlockHeader get header => $_getN(0);
  @$pb.TagNumber(1)
  set header(BlockHeader value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHeader() => $_has(0);
  @$pb.TagNumber(1)
  void clearHeader() => $_clearField(1);
  @$pb.TagNumber(1)
  BlockHeader ensureHeader() => $_ensure(0);

  @$pb.TagNumber(2)
  GhostdagData get ghostdagData => $_getN(1);
  @$pb.TagNumber(2)
  set ghostdagData(GhostdagData value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGhostdagData() => $_has(1);
  @$pb.TagNumber(2)
  void clearGhostdagData() => $_clearField(2);
  @$pb.TagNumber(2)
  GhostdagData ensureGhostdagData() => $_ensure(1);
}

class BlockGhostdagDataHashPair extends $pb.GeneratedMessage {
  factory BlockGhostdagDataHashPair({
    Hash? hash,
    GhostdagData? ghostdagData,
  }) {
    final result = create();
    if (hash != null) result.hash = hash;
    if (ghostdagData != null) result.ghostdagData = ghostdagData;
    return result;
  }

  BlockGhostdagDataHashPair._();

  factory BlockGhostdagDataHashPair.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BlockGhostdagDataHashPair.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlockGhostdagDataHashPair',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'hash', subBuilder: Hash.create)
    ..aOM<GhostdagData>(2, _omitFieldNames ? '' : 'ghostdagData',
        protoName: 'ghostdagData', subBuilder: GhostdagData.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockGhostdagDataHashPair clone() =>
      BlockGhostdagDataHashPair()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockGhostdagDataHashPair copyWith(
          void Function(BlockGhostdagDataHashPair) updates) =>
      super.copyWith((message) => updates(message as BlockGhostdagDataHashPair))
          as BlockGhostdagDataHashPair;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BlockGhostdagDataHashPair create() => BlockGhostdagDataHashPair._();
  @$core.override
  BlockGhostdagDataHashPair createEmptyInstance() => create();
  static $pb.PbList<BlockGhostdagDataHashPair> createRepeated() =>
      $pb.PbList<BlockGhostdagDataHashPair>();
  @$core.pragma('dart2js:noInline')
  static BlockGhostdagDataHashPair getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlockGhostdagDataHashPair>(create);
  static BlockGhostdagDataHashPair? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get hash => $_getN(0);
  @$pb.TagNumber(1)
  set hash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensureHash() => $_ensure(0);

  @$pb.TagNumber(2)
  GhostdagData get ghostdagData => $_getN(1);
  @$pb.TagNumber(2)
  set ghostdagData(GhostdagData value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGhostdagData() => $_has(1);
  @$pb.TagNumber(2)
  void clearGhostdagData() => $_clearField(2);
  @$pb.TagNumber(2)
  GhostdagData ensureGhostdagData() => $_ensure(1);
}

class GhostdagData extends $pb.GeneratedMessage {
  factory GhostdagData({
    $fixnum.Int64? blueScore,
    $core.List<$core.int>? blueWork,
    Hash? selectedParent,
    $core.Iterable<Hash>? mergeSetBlues,
    $core.Iterable<Hash>? mergeSetReds,
    $core.Iterable<BluesAnticoneSizes>? bluesAnticoneSizes,
  }) {
    final result = create();
    if (blueScore != null) result.blueScore = blueScore;
    if (blueWork != null) result.blueWork = blueWork;
    if (selectedParent != null) result.selectedParent = selectedParent;
    if (mergeSetBlues != null) result.mergeSetBlues.addAll(mergeSetBlues);
    if (mergeSetReds != null) result.mergeSetReds.addAll(mergeSetReds);
    if (bluesAnticoneSizes != null)
      result.bluesAnticoneSizes.addAll(bluesAnticoneSizes);
    return result;
  }

  GhostdagData._();

  factory GhostdagData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GhostdagData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GhostdagData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'blueScore', $pb.PbFieldType.OU6,
        protoName: 'blueScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'blueWork', $pb.PbFieldType.OY,
        protoName: 'blueWork')
    ..aOM<Hash>(3, _omitFieldNames ? '' : 'selectedParent',
        protoName: 'selectedParent', subBuilder: Hash.create)
    ..pc<Hash>(4, _omitFieldNames ? '' : 'mergeSetBlues', $pb.PbFieldType.PM,
        protoName: 'mergeSetBlues', subBuilder: Hash.create)
    ..pc<Hash>(5, _omitFieldNames ? '' : 'mergeSetReds', $pb.PbFieldType.PM,
        protoName: 'mergeSetReds', subBuilder: Hash.create)
    ..pc<BluesAnticoneSizes>(
        6, _omitFieldNames ? '' : 'bluesAnticoneSizes', $pb.PbFieldType.PM,
        protoName: 'bluesAnticoneSizes', subBuilder: BluesAnticoneSizes.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GhostdagData clone() => GhostdagData()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GhostdagData copyWith(void Function(GhostdagData) updates) =>
      super.copyWith((message) => updates(message as GhostdagData))
          as GhostdagData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GhostdagData create() => GhostdagData._();
  @$core.override
  GhostdagData createEmptyInstance() => create();
  static $pb.PbList<GhostdagData> createRepeated() =>
      $pb.PbList<GhostdagData>();
  @$core.pragma('dart2js:noInline')
  static GhostdagData getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GhostdagData>(create);
  static GhostdagData? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get blueScore => $_getI64(0);
  @$pb.TagNumber(1)
  set blueScore($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBlueScore() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlueScore() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get blueWork => $_getN(1);
  @$pb.TagNumber(2)
  set blueWork($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBlueWork() => $_has(1);
  @$pb.TagNumber(2)
  void clearBlueWork() => $_clearField(2);

  @$pb.TagNumber(3)
  Hash get selectedParent => $_getN(2);
  @$pb.TagNumber(3)
  set selectedParent(Hash value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSelectedParent() => $_has(2);
  @$pb.TagNumber(3)
  void clearSelectedParent() => $_clearField(3);
  @$pb.TagNumber(3)
  Hash ensureSelectedParent() => $_ensure(2);

  @$pb.TagNumber(4)
  $pb.PbList<Hash> get mergeSetBlues => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<Hash> get mergeSetReds => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<BluesAnticoneSizes> get bluesAnticoneSizes => $_getList(5);
}

class BluesAnticoneSizes extends $pb.GeneratedMessage {
  factory BluesAnticoneSizes({
    Hash? blueHash,
    $core.int? anticoneSize,
  }) {
    final result = create();
    if (blueHash != null) result.blueHash = blueHash;
    if (anticoneSize != null) result.anticoneSize = anticoneSize;
    return result;
  }

  BluesAnticoneSizes._();

  factory BluesAnticoneSizes.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BluesAnticoneSizes.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BluesAnticoneSizes',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<Hash>(1, _omitFieldNames ? '' : 'blueHash',
        protoName: 'blueHash', subBuilder: Hash.create)
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'anticoneSize', $pb.PbFieldType.OU3,
        protoName: 'anticoneSize')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BluesAnticoneSizes clone() => BluesAnticoneSizes()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BluesAnticoneSizes copyWith(void Function(BluesAnticoneSizes) updates) =>
      super.copyWith((message) => updates(message as BluesAnticoneSizes))
          as BluesAnticoneSizes;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BluesAnticoneSizes create() => BluesAnticoneSizes._();
  @$core.override
  BluesAnticoneSizes createEmptyInstance() => create();
  static $pb.PbList<BluesAnticoneSizes> createRepeated() =>
      $pb.PbList<BluesAnticoneSizes>();
  @$core.pragma('dart2js:noInline')
  static BluesAnticoneSizes getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BluesAnticoneSizes>(create);
  static BluesAnticoneSizes? _defaultInstance;

  @$pb.TagNumber(1)
  Hash get blueHash => $_getN(0);
  @$pb.TagNumber(1)
  set blueHash(Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBlueHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlueHash() => $_clearField(1);
  @$pb.TagNumber(1)
  Hash ensureBlueHash() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get anticoneSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set anticoneSize($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAnticoneSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearAnticoneSize() => $_clearField(2);
}

class DoneBlocksWithTrustedDataMessage extends $pb.GeneratedMessage {
  factory DoneBlocksWithTrustedDataMessage() => create();

  DoneBlocksWithTrustedDataMessage._();

  factory DoneBlocksWithTrustedDataMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DoneBlocksWithTrustedDataMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DoneBlocksWithTrustedDataMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DoneBlocksWithTrustedDataMessage clone() =>
      DoneBlocksWithTrustedDataMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DoneBlocksWithTrustedDataMessage copyWith(
          void Function(DoneBlocksWithTrustedDataMessage) updates) =>
      super.copyWith(
              (message) => updates(message as DoneBlocksWithTrustedDataMessage))
          as DoneBlocksWithTrustedDataMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DoneBlocksWithTrustedDataMessage create() =>
      DoneBlocksWithTrustedDataMessage._();
  @$core.override
  DoneBlocksWithTrustedDataMessage createEmptyInstance() => create();
  static $pb.PbList<DoneBlocksWithTrustedDataMessage> createRepeated() =>
      $pb.PbList<DoneBlocksWithTrustedDataMessage>();
  @$core.pragma('dart2js:noInline')
  static DoneBlocksWithTrustedDataMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DoneBlocksWithTrustedDataMessage>(
          create);
  static DoneBlocksWithTrustedDataMessage? _defaultInstance;
}

class PruningPointsMessage extends $pb.GeneratedMessage {
  factory PruningPointsMessage({
    $core.Iterable<BlockHeader>? headers,
  }) {
    final result = create();
    if (headers != null) result.headers.addAll(headers);
    return result;
  }

  PruningPointsMessage._();

  factory PruningPointsMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PruningPointsMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PruningPointsMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<BlockHeader>(1, _omitFieldNames ? '' : 'headers', $pb.PbFieldType.PM,
        subBuilder: BlockHeader.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointsMessage clone() =>
      PruningPointsMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointsMessage copyWith(void Function(PruningPointsMessage) updates) =>
      super.copyWith((message) => updates(message as PruningPointsMessage))
          as PruningPointsMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PruningPointsMessage create() => PruningPointsMessage._();
  @$core.override
  PruningPointsMessage createEmptyInstance() => create();
  static $pb.PbList<PruningPointsMessage> createRepeated() =>
      $pb.PbList<PruningPointsMessage>();
  @$core.pragma('dart2js:noInline')
  static PruningPointsMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PruningPointsMessage>(create);
  static PruningPointsMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BlockHeader> get headers => $_getList(0);
}

class RequestPruningPointProofMessage extends $pb.GeneratedMessage {
  factory RequestPruningPointProofMessage() => create();

  RequestPruningPointProofMessage._();

  factory RequestPruningPointProofMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestPruningPointProofMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestPruningPointProofMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestPruningPointProofMessage clone() =>
      RequestPruningPointProofMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestPruningPointProofMessage copyWith(
          void Function(RequestPruningPointProofMessage) updates) =>
      super.copyWith(
              (message) => updates(message as RequestPruningPointProofMessage))
          as RequestPruningPointProofMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestPruningPointProofMessage create() =>
      RequestPruningPointProofMessage._();
  @$core.override
  RequestPruningPointProofMessage createEmptyInstance() => create();
  static $pb.PbList<RequestPruningPointProofMessage> createRepeated() =>
      $pb.PbList<RequestPruningPointProofMessage>();
  @$core.pragma('dart2js:noInline')
  static RequestPruningPointProofMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestPruningPointProofMessage>(
          create);
  static RequestPruningPointProofMessage? _defaultInstance;
}

class PruningPointProofMessage extends $pb.GeneratedMessage {
  factory PruningPointProofMessage({
    $core.Iterable<PruningPointProofHeaderArray>? headers,
  }) {
    final result = create();
    if (headers != null) result.headers.addAll(headers);
    return result;
  }

  PruningPointProofMessage._();

  factory PruningPointProofMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PruningPointProofMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PruningPointProofMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<PruningPointProofHeaderArray>(
        1, _omitFieldNames ? '' : 'headers', $pb.PbFieldType.PM,
        subBuilder: PruningPointProofHeaderArray.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointProofMessage clone() =>
      PruningPointProofMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointProofMessage copyWith(
          void Function(PruningPointProofMessage) updates) =>
      super.copyWith((message) => updates(message as PruningPointProofMessage))
          as PruningPointProofMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PruningPointProofMessage create() => PruningPointProofMessage._();
  @$core.override
  PruningPointProofMessage createEmptyInstance() => create();
  static $pb.PbList<PruningPointProofMessage> createRepeated() =>
      $pb.PbList<PruningPointProofMessage>();
  @$core.pragma('dart2js:noInline')
  static PruningPointProofMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PruningPointProofMessage>(create);
  static PruningPointProofMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PruningPointProofHeaderArray> get headers => $_getList(0);
}

class PruningPointProofHeaderArray extends $pb.GeneratedMessage {
  factory PruningPointProofHeaderArray({
    $core.Iterable<BlockHeader>? headers,
  }) {
    final result = create();
    if (headers != null) result.headers.addAll(headers);
    return result;
  }

  PruningPointProofHeaderArray._();

  factory PruningPointProofHeaderArray.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PruningPointProofHeaderArray.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PruningPointProofHeaderArray',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<BlockHeader>(1, _omitFieldNames ? '' : 'headers', $pb.PbFieldType.PM,
        subBuilder: BlockHeader.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointProofHeaderArray clone() =>
      PruningPointProofHeaderArray()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointProofHeaderArray copyWith(
          void Function(PruningPointProofHeaderArray) updates) =>
      super.copyWith(
              (message) => updates(message as PruningPointProofHeaderArray))
          as PruningPointProofHeaderArray;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PruningPointProofHeaderArray create() =>
      PruningPointProofHeaderArray._();
  @$core.override
  PruningPointProofHeaderArray createEmptyInstance() => create();
  static $pb.PbList<PruningPointProofHeaderArray> createRepeated() =>
      $pb.PbList<PruningPointProofHeaderArray>();
  @$core.pragma('dart2js:noInline')
  static PruningPointProofHeaderArray getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PruningPointProofHeaderArray>(create);
  static PruningPointProofHeaderArray? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BlockHeader> get headers => $_getList(0);
}

class ReadyMessage extends $pb.GeneratedMessage {
  factory ReadyMessage() => create();

  ReadyMessage._();

  factory ReadyMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReadyMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadyMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadyMessage clone() => ReadyMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadyMessage copyWith(void Function(ReadyMessage) updates) =>
      super.copyWith((message) => updates(message as ReadyMessage))
          as ReadyMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReadyMessage create() => ReadyMessage._();
  @$core.override
  ReadyMessage createEmptyInstance() => create();
  static $pb.PbList<ReadyMessage> createRepeated() =>
      $pb.PbList<ReadyMessage>();
  @$core.pragma('dart2js:noInline')
  static ReadyMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadyMessage>(create);
  static ReadyMessage? _defaultInstance;
}

class BlockWithTrustedDataV4Message extends $pb.GeneratedMessage {
  factory BlockWithTrustedDataV4Message({
    BlockMessage? block,
    $core.Iterable<$fixnum.Int64>? daaWindowIndices,
    $core.Iterable<$fixnum.Int64>? ghostdagDataIndices,
  }) {
    final result = create();
    if (block != null) result.block = block;
    if (daaWindowIndices != null)
      result.daaWindowIndices.addAll(daaWindowIndices);
    if (ghostdagDataIndices != null)
      result.ghostdagDataIndices.addAll(ghostdagDataIndices);
    return result;
  }

  BlockWithTrustedDataV4Message._();

  factory BlockWithTrustedDataV4Message.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BlockWithTrustedDataV4Message.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlockWithTrustedDataV4Message',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<BlockMessage>(1, _omitFieldNames ? '' : 'block',
        subBuilder: BlockMessage.create)
    ..p<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'daaWindowIndices', $pb.PbFieldType.KU6,
        protoName: 'daaWindowIndices')
    ..p<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'ghostdagDataIndices', $pb.PbFieldType.KU6,
        protoName: 'ghostdagDataIndices')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockWithTrustedDataV4Message clone() =>
      BlockWithTrustedDataV4Message()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockWithTrustedDataV4Message copyWith(
          void Function(BlockWithTrustedDataV4Message) updates) =>
      super.copyWith(
              (message) => updates(message as BlockWithTrustedDataV4Message))
          as BlockWithTrustedDataV4Message;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BlockWithTrustedDataV4Message create() =>
      BlockWithTrustedDataV4Message._();
  @$core.override
  BlockWithTrustedDataV4Message createEmptyInstance() => create();
  static $pb.PbList<BlockWithTrustedDataV4Message> createRepeated() =>
      $pb.PbList<BlockWithTrustedDataV4Message>();
  @$core.pragma('dart2js:noInline')
  static BlockWithTrustedDataV4Message getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlockWithTrustedDataV4Message>(create);
  static BlockWithTrustedDataV4Message? _defaultInstance;

  @$pb.TagNumber(1)
  BlockMessage get block => $_getN(0);
  @$pb.TagNumber(1)
  set block(BlockMessage value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBlock() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlock() => $_clearField(1);
  @$pb.TagNumber(1)
  BlockMessage ensureBlock() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get daaWindowIndices => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get ghostdagDataIndices => $_getList(2);
}

class TrustedDataMessage extends $pb.GeneratedMessage {
  factory TrustedDataMessage({
    $core.Iterable<DaaBlockV4>? daaWindow,
    $core.Iterable<BlockGhostdagDataHashPair>? ghostdagData,
  }) {
    final result = create();
    if (daaWindow != null) result.daaWindow.addAll(daaWindow);
    if (ghostdagData != null) result.ghostdagData.addAll(ghostdagData);
    return result;
  }

  TrustedDataMessage._();

  factory TrustedDataMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TrustedDataMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrustedDataMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<DaaBlockV4>(1, _omitFieldNames ? '' : 'daaWindow', $pb.PbFieldType.PM,
        protoName: 'daaWindow', subBuilder: DaaBlockV4.create)
    ..pc<BlockGhostdagDataHashPair>(
        2, _omitFieldNames ? '' : 'ghostdagData', $pb.PbFieldType.PM,
        protoName: 'ghostdagData', subBuilder: BlockGhostdagDataHashPair.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrustedDataMessage clone() => TrustedDataMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrustedDataMessage copyWith(void Function(TrustedDataMessage) updates) =>
      super.copyWith((message) => updates(message as TrustedDataMessage))
          as TrustedDataMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TrustedDataMessage create() => TrustedDataMessage._();
  @$core.override
  TrustedDataMessage createEmptyInstance() => create();
  static $pb.PbList<TrustedDataMessage> createRepeated() =>
      $pb.PbList<TrustedDataMessage>();
  @$core.pragma('dart2js:noInline')
  static TrustedDataMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TrustedDataMessage>(create);
  static TrustedDataMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DaaBlockV4> get daaWindow => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<BlockGhostdagDataHashPair> get ghostdagData => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
