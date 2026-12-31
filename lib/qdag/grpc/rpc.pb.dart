// This is a generated file - do not edit.
//
// Generated from rpc.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'p2p.pb.dart' as $0;
import 'rpc.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'rpc.pbenum.dart';

/// RPCError represents a generic non-internal error.
///
/// Receivers of any ResponseMessage are expected to check whether its error field is not null.
class RPCError extends $pb.GeneratedMessage {
  factory RPCError({
    $core.String? message,
  }) {
    final result = create();
    if (message != null) result.message = message;
    return result;
  }

  RPCError._();

  factory RPCError.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RPCError.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RPCError',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RPCError clone() => RPCError()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RPCError copyWith(void Function(RPCError) updates) =>
      super.copyWith((message) => updates(message as RPCError)) as RPCError;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RPCError create() => RPCError._();
  @$core.override
  RPCError createEmptyInstance() => create();
  static $pb.PbList<RPCError> createRepeated() => $pb.PbList<RPCError>();
  @$core.pragma('dart2js:noInline')
  static RPCError getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RPCError>(create);
  static RPCError? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get message => $_getSZ(0);
  @$pb.TagNumber(1)
  set message($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);
}

class RpcBlock extends $pb.GeneratedMessage {
  factory RpcBlock({
    RpcBlockHeader? header,
    $core.Iterable<RpcTransaction>? transactions,
    RpcBlockVerboseData? verboseData,
  }) {
    final result = create();
    if (header != null) result.header = header;
    if (transactions != null) result.transactions.addAll(transactions);
    if (verboseData != null) result.verboseData = verboseData;
    return result;
  }

  RpcBlock._();

  factory RpcBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcBlockHeader>(1, _omitFieldNames ? '' : 'header',
        subBuilder: RpcBlockHeader.create)
    ..pc<RpcTransaction>(
        2, _omitFieldNames ? '' : 'transactions', $pb.PbFieldType.PM,
        subBuilder: RpcTransaction.create)
    ..aOM<RpcBlockVerboseData>(3, _omitFieldNames ? '' : 'verboseData',
        protoName: 'verboseData', subBuilder: RpcBlockVerboseData.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcBlock clone() => RpcBlock()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcBlock copyWith(void Function(RpcBlock) updates) =>
      super.copyWith((message) => updates(message as RpcBlock)) as RpcBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcBlock create() => RpcBlock._();
  @$core.override
  RpcBlock createEmptyInstance() => create();
  static $pb.PbList<RpcBlock> createRepeated() => $pb.PbList<RpcBlock>();
  @$core.pragma('dart2js:noInline')
  static RpcBlock getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RpcBlock>(create);
  static RpcBlock? _defaultInstance;

  @$pb.TagNumber(1)
  RpcBlockHeader get header => $_getN(0);
  @$pb.TagNumber(1)
  set header(RpcBlockHeader value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHeader() => $_has(0);
  @$pb.TagNumber(1)
  void clearHeader() => $_clearField(1);
  @$pb.TagNumber(1)
  RpcBlockHeader ensureHeader() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<RpcTransaction> get transactions => $_getList(1);

  @$pb.TagNumber(3)
  RpcBlockVerboseData get verboseData => $_getN(2);
  @$pb.TagNumber(3)
  set verboseData(RpcBlockVerboseData value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasVerboseData() => $_has(2);
  @$pb.TagNumber(3)
  void clearVerboseData() => $_clearField(3);
  @$pb.TagNumber(3)
  RpcBlockVerboseData ensureVerboseData() => $_ensure(2);
}

class RpcBlockHeader extends $pb.GeneratedMessage {
  factory RpcBlockHeader({
    $core.int? version,
    $core.String? hashMerkleRoot,
    $core.String? acceptedIdMerkleRoot,
    $core.String? utxoCommitment,
    $fixnum.Int64? timestamp,
    $core.int? bits,
    $fixnum.Int64? nonce,
    $fixnum.Int64? daaScore,
    $core.String? blueWork,
    $core.Iterable<RpcBlockLevelParents>? parents,
    $fixnum.Int64? blueScore,
    $core.String? pruningPoint,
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

  RpcBlockHeader._();

  factory RpcBlockHeader.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcBlockHeader.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcBlockHeader',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'hashMerkleRoot',
        protoName: 'hashMerkleRoot')
    ..aOS(4, _omitFieldNames ? '' : 'acceptedIdMerkleRoot',
        protoName: 'acceptedIdMerkleRoot')
    ..aOS(5, _omitFieldNames ? '' : 'utxoCommitment',
        protoName: 'utxoCommitment')
    ..aInt64(6, _omitFieldNames ? '' : 'timestamp')
    ..a<$core.int>(7, _omitFieldNames ? '' : 'bits', $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(8, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'daaScore', $pb.PbFieldType.OU6,
        protoName: 'daaScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(10, _omitFieldNames ? '' : 'blueWork', protoName: 'blueWork')
    ..pc<RpcBlockLevelParents>(
        12, _omitFieldNames ? '' : 'parents', $pb.PbFieldType.PM,
        subBuilder: RpcBlockLevelParents.create)
    ..a<$fixnum.Int64>(
        13, _omitFieldNames ? '' : 'blueScore', $pb.PbFieldType.OU6,
        protoName: 'blueScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(14, _omitFieldNames ? '' : 'pruningPoint', protoName: 'pruningPoint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcBlockHeader clone() => RpcBlockHeader()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcBlockHeader copyWith(void Function(RpcBlockHeader) updates) =>
      super.copyWith((message) => updates(message as RpcBlockHeader))
          as RpcBlockHeader;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcBlockHeader create() => RpcBlockHeader._();
  @$core.override
  RpcBlockHeader createEmptyInstance() => create();
  static $pb.PbList<RpcBlockHeader> createRepeated() =>
      $pb.PbList<RpcBlockHeader>();
  @$core.pragma('dart2js:noInline')
  static RpcBlockHeader getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcBlockHeader>(create);
  static RpcBlockHeader? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get version => $_getIZ(0);
  @$pb.TagNumber(1)
  set version($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(3)
  $core.String get hashMerkleRoot => $_getSZ(1);
  @$pb.TagNumber(3)
  set hashMerkleRoot($core.String value) => $_setString(1, value);
  @$pb.TagNumber(3)
  $core.bool hasHashMerkleRoot() => $_has(1);
  @$pb.TagNumber(3)
  void clearHashMerkleRoot() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get acceptedIdMerkleRoot => $_getSZ(2);
  @$pb.TagNumber(4)
  set acceptedIdMerkleRoot($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasAcceptedIdMerkleRoot() => $_has(2);
  @$pb.TagNumber(4)
  void clearAcceptedIdMerkleRoot() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get utxoCommitment => $_getSZ(3);
  @$pb.TagNumber(5)
  set utxoCommitment($core.String value) => $_setString(3, value);
  @$pb.TagNumber(5)
  $core.bool hasUtxoCommitment() => $_has(3);
  @$pb.TagNumber(5)
  void clearUtxoCommitment() => $_clearField(5);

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
  $core.String get blueWork => $_getSZ(8);
  @$pb.TagNumber(10)
  set blueWork($core.String value) => $_setString(8, value);
  @$pb.TagNumber(10)
  $core.bool hasBlueWork() => $_has(8);
  @$pb.TagNumber(10)
  void clearBlueWork() => $_clearField(10);

  @$pb.TagNumber(12)
  $pb.PbList<RpcBlockLevelParents> get parents => $_getList(9);

  @$pb.TagNumber(13)
  $fixnum.Int64 get blueScore => $_getI64(10);
  @$pb.TagNumber(13)
  set blueScore($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(13)
  $core.bool hasBlueScore() => $_has(10);
  @$pb.TagNumber(13)
  void clearBlueScore() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get pruningPoint => $_getSZ(11);
  @$pb.TagNumber(14)
  set pruningPoint($core.String value) => $_setString(11, value);
  @$pb.TagNumber(14)
  $core.bool hasPruningPoint() => $_has(11);
  @$pb.TagNumber(14)
  void clearPruningPoint() => $_clearField(14);
}

class RpcBlockLevelParents extends $pb.GeneratedMessage {
  factory RpcBlockLevelParents({
    $core.Iterable<$core.String>? parentHashes,
  }) {
    final result = create();
    if (parentHashes != null) result.parentHashes.addAll(parentHashes);
    return result;
  }

  RpcBlockLevelParents._();

  factory RpcBlockLevelParents.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcBlockLevelParents.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcBlockLevelParents',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'parentHashes', protoName: 'parentHashes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcBlockLevelParents clone() =>
      RpcBlockLevelParents()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcBlockLevelParents copyWith(void Function(RpcBlockLevelParents) updates) =>
      super.copyWith((message) => updates(message as RpcBlockLevelParents))
          as RpcBlockLevelParents;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcBlockLevelParents create() => RpcBlockLevelParents._();
  @$core.override
  RpcBlockLevelParents createEmptyInstance() => create();
  static $pb.PbList<RpcBlockLevelParents> createRepeated() =>
      $pb.PbList<RpcBlockLevelParents>();
  @$core.pragma('dart2js:noInline')
  static RpcBlockLevelParents getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcBlockLevelParents>(create);
  static RpcBlockLevelParents? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get parentHashes => $_getList(0);
}

class RpcBlockVerboseData extends $pb.GeneratedMessage {
  factory RpcBlockVerboseData({
    $core.String? hash,
    $core.double? difficulty,
    $core.String? selectedParentHash,
    $core.Iterable<$core.String>? transactionIds,
    $core.bool? isHeaderOnly,
    $fixnum.Int64? blueScore,
    $core.Iterable<$core.String>? childrenHashes,
    $core.Iterable<$core.String>? mergeSetBluesHashes,
    $core.Iterable<$core.String>? mergeSetRedsHashes,
    $core.bool? isChainBlock,
  }) {
    final result = create();
    if (hash != null) result.hash = hash;
    if (difficulty != null) result.difficulty = difficulty;
    if (selectedParentHash != null)
      result.selectedParentHash = selectedParentHash;
    if (transactionIds != null) result.transactionIds.addAll(transactionIds);
    if (isHeaderOnly != null) result.isHeaderOnly = isHeaderOnly;
    if (blueScore != null) result.blueScore = blueScore;
    if (childrenHashes != null) result.childrenHashes.addAll(childrenHashes);
    if (mergeSetBluesHashes != null)
      result.mergeSetBluesHashes.addAll(mergeSetBluesHashes);
    if (mergeSetRedsHashes != null)
      result.mergeSetRedsHashes.addAll(mergeSetRedsHashes);
    if (isChainBlock != null) result.isChainBlock = isChainBlock;
    return result;
  }

  RpcBlockVerboseData._();

  factory RpcBlockVerboseData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcBlockVerboseData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcBlockVerboseData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'hash')
    ..a<$core.double>(
        11, _omitFieldNames ? '' : 'difficulty', $pb.PbFieldType.OD)
    ..aOS(13, _omitFieldNames ? '' : 'selectedParentHash',
        protoName: 'selectedParentHash')
    ..pPS(14, _omitFieldNames ? '' : 'transactionIds',
        protoName: 'transactionIds')
    ..aOB(15, _omitFieldNames ? '' : 'isHeaderOnly', protoName: 'isHeaderOnly')
    ..a<$fixnum.Int64>(
        16, _omitFieldNames ? '' : 'blueScore', $pb.PbFieldType.OU6,
        protoName: 'blueScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPS(17, _omitFieldNames ? '' : 'childrenHashes',
        protoName: 'childrenHashes')
    ..pPS(18, _omitFieldNames ? '' : 'mergeSetBluesHashes',
        protoName: 'mergeSetBluesHashes')
    ..pPS(19, _omitFieldNames ? '' : 'mergeSetRedsHashes',
        protoName: 'mergeSetRedsHashes')
    ..aOB(20, _omitFieldNames ? '' : 'isChainBlock', protoName: 'isChainBlock')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcBlockVerboseData clone() => RpcBlockVerboseData()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcBlockVerboseData copyWith(void Function(RpcBlockVerboseData) updates) =>
      super.copyWith((message) => updates(message as RpcBlockVerboseData))
          as RpcBlockVerboseData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcBlockVerboseData create() => RpcBlockVerboseData._();
  @$core.override
  RpcBlockVerboseData createEmptyInstance() => create();
  static $pb.PbList<RpcBlockVerboseData> createRepeated() =>
      $pb.PbList<RpcBlockVerboseData>();
  @$core.pragma('dart2js:noInline')
  static RpcBlockVerboseData getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcBlockVerboseData>(create);
  static RpcBlockVerboseData? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get hash => $_getSZ(0);
  @$pb.TagNumber(1)
  set hash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHash() => $_clearField(1);

  @$pb.TagNumber(11)
  $core.double get difficulty => $_getN(1);
  @$pb.TagNumber(11)
  set difficulty($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(11)
  $core.bool hasDifficulty() => $_has(1);
  @$pb.TagNumber(11)
  void clearDifficulty() => $_clearField(11);

  @$pb.TagNumber(13)
  $core.String get selectedParentHash => $_getSZ(2);
  @$pb.TagNumber(13)
  set selectedParentHash($core.String value) => $_setString(2, value);
  @$pb.TagNumber(13)
  $core.bool hasSelectedParentHash() => $_has(2);
  @$pb.TagNumber(13)
  void clearSelectedParentHash() => $_clearField(13);

  @$pb.TagNumber(14)
  $pb.PbList<$core.String> get transactionIds => $_getList(3);

  @$pb.TagNumber(15)
  $core.bool get isHeaderOnly => $_getBF(4);
  @$pb.TagNumber(15)
  set isHeaderOnly($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(15)
  $core.bool hasIsHeaderOnly() => $_has(4);
  @$pb.TagNumber(15)
  void clearIsHeaderOnly() => $_clearField(15);

  @$pb.TagNumber(16)
  $fixnum.Int64 get blueScore => $_getI64(5);
  @$pb.TagNumber(16)
  set blueScore($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(16)
  $core.bool hasBlueScore() => $_has(5);
  @$pb.TagNumber(16)
  void clearBlueScore() => $_clearField(16);

  @$pb.TagNumber(17)
  $pb.PbList<$core.String> get childrenHashes => $_getList(6);

  @$pb.TagNumber(18)
  $pb.PbList<$core.String> get mergeSetBluesHashes => $_getList(7);

  @$pb.TagNumber(19)
  $pb.PbList<$core.String> get mergeSetRedsHashes => $_getList(8);

  @$pb.TagNumber(20)
  $core.bool get isChainBlock => $_getBF(9);
  @$pb.TagNumber(20)
  set isChainBlock($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(20)
  $core.bool hasIsChainBlock() => $_has(9);
  @$pb.TagNumber(20)
  void clearIsChainBlock() => $_clearField(20);
}

class RpcTransaction extends $pb.GeneratedMessage {
  factory RpcTransaction({
    $core.int? version,
    $core.Iterable<RpcTransactionInput>? inputs,
    $core.Iterable<RpcTransactionOutput>? outputs,
    $fixnum.Int64? lockTime,
    $core.String? subnetworkId,
    $fixnum.Int64? gas,
    $core.String? payload,
    RpcTransactionVerboseData? verboseData,
  }) {
    final result = create();
    if (version != null) result.version = version;
    if (inputs != null) result.inputs.addAll(inputs);
    if (outputs != null) result.outputs.addAll(outputs);
    if (lockTime != null) result.lockTime = lockTime;
    if (subnetworkId != null) result.subnetworkId = subnetworkId;
    if (gas != null) result.gas = gas;
    if (payload != null) result.payload = payload;
    if (verboseData != null) result.verboseData = verboseData;
    return result;
  }

  RpcTransaction._();

  factory RpcTransaction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcTransaction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcTransaction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU3)
    ..pc<RpcTransactionInput>(
        2, _omitFieldNames ? '' : 'inputs', $pb.PbFieldType.PM,
        subBuilder: RpcTransactionInput.create)
    ..pc<RpcTransactionOutput>(
        3, _omitFieldNames ? '' : 'outputs', $pb.PbFieldType.PM,
        subBuilder: RpcTransactionOutput.create)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'lockTime', $pb.PbFieldType.OU6,
        protoName: 'lockTime', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(5, _omitFieldNames ? '' : 'subnetworkId', protoName: 'subnetworkId')
    ..a<$fixnum.Int64>(6, _omitFieldNames ? '' : 'gas', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(8, _omitFieldNames ? '' : 'payload')
    ..aOM<RpcTransactionVerboseData>(9, _omitFieldNames ? '' : 'verboseData',
        protoName: 'verboseData', subBuilder: RpcTransactionVerboseData.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransaction clone() => RpcTransaction()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransaction copyWith(void Function(RpcTransaction) updates) =>
      super.copyWith((message) => updates(message as RpcTransaction))
          as RpcTransaction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcTransaction create() => RpcTransaction._();
  @$core.override
  RpcTransaction createEmptyInstance() => create();
  static $pb.PbList<RpcTransaction> createRepeated() =>
      $pb.PbList<RpcTransaction>();
  @$core.pragma('dart2js:noInline')
  static RpcTransaction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcTransaction>(create);
  static RpcTransaction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get version => $_getIZ(0);
  @$pb.TagNumber(1)
  set version($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<RpcTransactionInput> get inputs => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<RpcTransactionOutput> get outputs => $_getList(2);

  @$pb.TagNumber(4)
  $fixnum.Int64 get lockTime => $_getI64(3);
  @$pb.TagNumber(4)
  set lockTime($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLockTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearLockTime() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get subnetworkId => $_getSZ(4);
  @$pb.TagNumber(5)
  set subnetworkId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubnetworkId() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubnetworkId() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get gas => $_getI64(5);
  @$pb.TagNumber(6)
  set gas($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGas() => $_has(5);
  @$pb.TagNumber(6)
  void clearGas() => $_clearField(6);

  @$pb.TagNumber(8)
  $core.String get payload => $_getSZ(6);
  @$pb.TagNumber(8)
  set payload($core.String value) => $_setString(6, value);
  @$pb.TagNumber(8)
  $core.bool hasPayload() => $_has(6);
  @$pb.TagNumber(8)
  void clearPayload() => $_clearField(8);

  @$pb.TagNumber(9)
  RpcTransactionVerboseData get verboseData => $_getN(7);
  @$pb.TagNumber(9)
  set verboseData(RpcTransactionVerboseData value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasVerboseData() => $_has(7);
  @$pb.TagNumber(9)
  void clearVerboseData() => $_clearField(9);
  @$pb.TagNumber(9)
  RpcTransactionVerboseData ensureVerboseData() => $_ensure(7);
}

class RpcTransactionInput extends $pb.GeneratedMessage {
  factory RpcTransactionInput({
    RpcOutpoint? previousOutpoint,
    $core.String? signatureScript,
    $fixnum.Int64? sequence,
    RpcTransactionInputVerboseData? verboseData,
    $core.int? sigOpCount,
  }) {
    final result = create();
    if (previousOutpoint != null) result.previousOutpoint = previousOutpoint;
    if (signatureScript != null) result.signatureScript = signatureScript;
    if (sequence != null) result.sequence = sequence;
    if (verboseData != null) result.verboseData = verboseData;
    if (sigOpCount != null) result.sigOpCount = sigOpCount;
    return result;
  }

  RpcTransactionInput._();

  factory RpcTransactionInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcTransactionInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcTransactionInput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcOutpoint>(1, _omitFieldNames ? '' : 'previousOutpoint',
        protoName: 'previousOutpoint', subBuilder: RpcOutpoint.create)
    ..aOS(2, _omitFieldNames ? '' : 'signatureScript',
        protoName: 'signatureScript')
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'sequence', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RpcTransactionInputVerboseData>(
        4, _omitFieldNames ? '' : 'verboseData',
        protoName: 'verboseData',
        subBuilder: RpcTransactionInputVerboseData.create)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'sigOpCount', $pb.PbFieldType.OU3,
        protoName: 'sigOpCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionInput clone() => RpcTransactionInput()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionInput copyWith(void Function(RpcTransactionInput) updates) =>
      super.copyWith((message) => updates(message as RpcTransactionInput))
          as RpcTransactionInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcTransactionInput create() => RpcTransactionInput._();
  @$core.override
  RpcTransactionInput createEmptyInstance() => create();
  static $pb.PbList<RpcTransactionInput> createRepeated() =>
      $pb.PbList<RpcTransactionInput>();
  @$core.pragma('dart2js:noInline')
  static RpcTransactionInput getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcTransactionInput>(create);
  static RpcTransactionInput? _defaultInstance;

  @$pb.TagNumber(1)
  RpcOutpoint get previousOutpoint => $_getN(0);
  @$pb.TagNumber(1)
  set previousOutpoint(RpcOutpoint value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPreviousOutpoint() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreviousOutpoint() => $_clearField(1);
  @$pb.TagNumber(1)
  RpcOutpoint ensurePreviousOutpoint() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get signatureScript => $_getSZ(1);
  @$pb.TagNumber(2)
  set signatureScript($core.String value) => $_setString(1, value);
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
  RpcTransactionInputVerboseData get verboseData => $_getN(3);
  @$pb.TagNumber(4)
  set verboseData(RpcTransactionInputVerboseData value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasVerboseData() => $_has(3);
  @$pb.TagNumber(4)
  void clearVerboseData() => $_clearField(4);
  @$pb.TagNumber(4)
  RpcTransactionInputVerboseData ensureVerboseData() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.int get sigOpCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set sigOpCount($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSigOpCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearSigOpCount() => $_clearField(5);
}

class RpcScriptPublicKey extends $pb.GeneratedMessage {
  factory RpcScriptPublicKey({
    $core.int? version,
    $core.String? scriptPublicKey,
  }) {
    final result = create();
    if (version != null) result.version = version;
    if (scriptPublicKey != null) result.scriptPublicKey = scriptPublicKey;
    return result;
  }

  RpcScriptPublicKey._();

  factory RpcScriptPublicKey.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcScriptPublicKey.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcScriptPublicKey',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'scriptPublicKey',
        protoName: 'scriptPublicKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcScriptPublicKey clone() => RpcScriptPublicKey()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcScriptPublicKey copyWith(void Function(RpcScriptPublicKey) updates) =>
      super.copyWith((message) => updates(message as RpcScriptPublicKey))
          as RpcScriptPublicKey;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcScriptPublicKey create() => RpcScriptPublicKey._();
  @$core.override
  RpcScriptPublicKey createEmptyInstance() => create();
  static $pb.PbList<RpcScriptPublicKey> createRepeated() =>
      $pb.PbList<RpcScriptPublicKey>();
  @$core.pragma('dart2js:noInline')
  static RpcScriptPublicKey getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcScriptPublicKey>(create);
  static RpcScriptPublicKey? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get version => $_getIZ(0);
  @$pb.TagNumber(1)
  set version($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get scriptPublicKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set scriptPublicKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScriptPublicKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearScriptPublicKey() => $_clearField(2);
}

class RpcTransactionOutput extends $pb.GeneratedMessage {
  factory RpcTransactionOutput({
    $fixnum.Int64? amount,
    RpcScriptPublicKey? scriptPublicKey,
    RpcTransactionOutputVerboseData? verboseData,
  }) {
    final result = create();
    if (amount != null) result.amount = amount;
    if (scriptPublicKey != null) result.scriptPublicKey = scriptPublicKey;
    if (verboseData != null) result.verboseData = verboseData;
    return result;
  }

  RpcTransactionOutput._();

  factory RpcTransactionOutput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcTransactionOutput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcTransactionOutput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'amount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RpcScriptPublicKey>(2, _omitFieldNames ? '' : 'scriptPublicKey',
        protoName: 'scriptPublicKey', subBuilder: RpcScriptPublicKey.create)
    ..aOM<RpcTransactionOutputVerboseData>(
        3, _omitFieldNames ? '' : 'verboseData',
        protoName: 'verboseData',
        subBuilder: RpcTransactionOutputVerboseData.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionOutput clone() =>
      RpcTransactionOutput()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionOutput copyWith(void Function(RpcTransactionOutput) updates) =>
      super.copyWith((message) => updates(message as RpcTransactionOutput))
          as RpcTransactionOutput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcTransactionOutput create() => RpcTransactionOutput._();
  @$core.override
  RpcTransactionOutput createEmptyInstance() => create();
  static $pb.PbList<RpcTransactionOutput> createRepeated() =>
      $pb.PbList<RpcTransactionOutput>();
  @$core.pragma('dart2js:noInline')
  static RpcTransactionOutput getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcTransactionOutput>(create);
  static RpcTransactionOutput? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get amount => $_getI64(0);
  @$pb.TagNumber(1)
  set amount($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAmount() => $_has(0);
  @$pb.TagNumber(1)
  void clearAmount() => $_clearField(1);

  @$pb.TagNumber(2)
  RpcScriptPublicKey get scriptPublicKey => $_getN(1);
  @$pb.TagNumber(2)
  set scriptPublicKey(RpcScriptPublicKey value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScriptPublicKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearScriptPublicKey() => $_clearField(2);
  @$pb.TagNumber(2)
  RpcScriptPublicKey ensureScriptPublicKey() => $_ensure(1);

  @$pb.TagNumber(3)
  RpcTransactionOutputVerboseData get verboseData => $_getN(2);
  @$pb.TagNumber(3)
  set verboseData(RpcTransactionOutputVerboseData value) =>
      $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasVerboseData() => $_has(2);
  @$pb.TagNumber(3)
  void clearVerboseData() => $_clearField(3);
  @$pb.TagNumber(3)
  RpcTransactionOutputVerboseData ensureVerboseData() => $_ensure(2);
}

class RpcOutpoint extends $pb.GeneratedMessage {
  factory RpcOutpoint({
    $core.String? transactionId,
    $core.int? index,
  }) {
    final result = create();
    if (transactionId != null) result.transactionId = transactionId;
    if (index != null) result.index = index;
    return result;
  }

  RpcOutpoint._();

  factory RpcOutpoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcOutpoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcOutpoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'transactionId', protoName: 'transactionId')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'index', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcOutpoint clone() => RpcOutpoint()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcOutpoint copyWith(void Function(RpcOutpoint) updates) =>
      super.copyWith((message) => updates(message as RpcOutpoint))
          as RpcOutpoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcOutpoint create() => RpcOutpoint._();
  @$core.override
  RpcOutpoint createEmptyInstance() => create();
  static $pb.PbList<RpcOutpoint> createRepeated() => $pb.PbList<RpcOutpoint>();
  @$core.pragma('dart2js:noInline')
  static RpcOutpoint getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcOutpoint>(create);
  static RpcOutpoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get transactionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set transactionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTransactionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransactionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get index => $_getIZ(1);
  @$pb.TagNumber(2)
  set index($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIndex() => $_has(1);
  @$pb.TagNumber(2)
  void clearIndex() => $_clearField(2);
}

class RpcUtxoEntry extends $pb.GeneratedMessage {
  factory RpcUtxoEntry({
    $fixnum.Int64? amount,
    RpcScriptPublicKey? scriptPublicKey,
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

  RpcUtxoEntry._();

  factory RpcUtxoEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcUtxoEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcUtxoEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'amount', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RpcScriptPublicKey>(2, _omitFieldNames ? '' : 'scriptPublicKey',
        protoName: 'scriptPublicKey', subBuilder: RpcScriptPublicKey.create)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'blockDaaScore', $pb.PbFieldType.OU6,
        protoName: 'blockDaaScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(4, _omitFieldNames ? '' : 'isCoinbase', protoName: 'isCoinbase')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcUtxoEntry clone() => RpcUtxoEntry()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcUtxoEntry copyWith(void Function(RpcUtxoEntry) updates) =>
      super.copyWith((message) => updates(message as RpcUtxoEntry))
          as RpcUtxoEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcUtxoEntry create() => RpcUtxoEntry._();
  @$core.override
  RpcUtxoEntry createEmptyInstance() => create();
  static $pb.PbList<RpcUtxoEntry> createRepeated() =>
      $pb.PbList<RpcUtxoEntry>();
  @$core.pragma('dart2js:noInline')
  static RpcUtxoEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcUtxoEntry>(create);
  static RpcUtxoEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get amount => $_getI64(0);
  @$pb.TagNumber(1)
  set amount($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAmount() => $_has(0);
  @$pb.TagNumber(1)
  void clearAmount() => $_clearField(1);

  @$pb.TagNumber(2)
  RpcScriptPublicKey get scriptPublicKey => $_getN(1);
  @$pb.TagNumber(2)
  set scriptPublicKey(RpcScriptPublicKey value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScriptPublicKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearScriptPublicKey() => $_clearField(2);
  @$pb.TagNumber(2)
  RpcScriptPublicKey ensureScriptPublicKey() => $_ensure(1);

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

class RpcTransactionVerboseData extends $pb.GeneratedMessage {
  factory RpcTransactionVerboseData({
    $core.String? transactionId,
    $core.String? hash,
    $fixnum.Int64? mass,
    $core.String? blockHash,
    $fixnum.Int64? blockTime,
  }) {
    final result = create();
    if (transactionId != null) result.transactionId = transactionId;
    if (hash != null) result.hash = hash;
    if (mass != null) result.mass = mass;
    if (blockHash != null) result.blockHash = blockHash;
    if (blockTime != null) result.blockTime = blockTime;
    return result;
  }

  RpcTransactionVerboseData._();

  factory RpcTransactionVerboseData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcTransactionVerboseData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcTransactionVerboseData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'transactionId', protoName: 'transactionId')
    ..aOS(2, _omitFieldNames ? '' : 'hash')
    ..a<$fixnum.Int64>(4, _omitFieldNames ? '' : 'mass', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(12, _omitFieldNames ? '' : 'blockHash', protoName: 'blockHash')
    ..a<$fixnum.Int64>(
        14, _omitFieldNames ? '' : 'blockTime', $pb.PbFieldType.OU6,
        protoName: 'blockTime', defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionVerboseData clone() =>
      RpcTransactionVerboseData()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionVerboseData copyWith(
          void Function(RpcTransactionVerboseData) updates) =>
      super.copyWith((message) => updates(message as RpcTransactionVerboseData))
          as RpcTransactionVerboseData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcTransactionVerboseData create() => RpcTransactionVerboseData._();
  @$core.override
  RpcTransactionVerboseData createEmptyInstance() => create();
  static $pb.PbList<RpcTransactionVerboseData> createRepeated() =>
      $pb.PbList<RpcTransactionVerboseData>();
  @$core.pragma('dart2js:noInline')
  static RpcTransactionVerboseData getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcTransactionVerboseData>(create);
  static RpcTransactionVerboseData? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get transactionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set transactionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTransactionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransactionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get hash => $_getSZ(1);
  @$pb.TagNumber(2)
  set hash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearHash() => $_clearField(2);

  @$pb.TagNumber(4)
  $fixnum.Int64 get mass => $_getI64(2);
  @$pb.TagNumber(4)
  set mass($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(4)
  $core.bool hasMass() => $_has(2);
  @$pb.TagNumber(4)
  void clearMass() => $_clearField(4);

  @$pb.TagNumber(12)
  $core.String get blockHash => $_getSZ(3);
  @$pb.TagNumber(12)
  set blockHash($core.String value) => $_setString(3, value);
  @$pb.TagNumber(12)
  $core.bool hasBlockHash() => $_has(3);
  @$pb.TagNumber(12)
  void clearBlockHash() => $_clearField(12);

  @$pb.TagNumber(14)
  $fixnum.Int64 get blockTime => $_getI64(4);
  @$pb.TagNumber(14)
  set blockTime($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(14)
  $core.bool hasBlockTime() => $_has(4);
  @$pb.TagNumber(14)
  void clearBlockTime() => $_clearField(14);
}

class RpcTransactionInputVerboseData extends $pb.GeneratedMessage {
  factory RpcTransactionInputVerboseData() => create();

  RpcTransactionInputVerboseData._();

  factory RpcTransactionInputVerboseData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcTransactionInputVerboseData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcTransactionInputVerboseData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionInputVerboseData clone() =>
      RpcTransactionInputVerboseData()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionInputVerboseData copyWith(
          void Function(RpcTransactionInputVerboseData) updates) =>
      super.copyWith(
              (message) => updates(message as RpcTransactionInputVerboseData))
          as RpcTransactionInputVerboseData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcTransactionInputVerboseData create() =>
      RpcTransactionInputVerboseData._();
  @$core.override
  RpcTransactionInputVerboseData createEmptyInstance() => create();
  static $pb.PbList<RpcTransactionInputVerboseData> createRepeated() =>
      $pb.PbList<RpcTransactionInputVerboseData>();
  @$core.pragma('dart2js:noInline')
  static RpcTransactionInputVerboseData getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcTransactionInputVerboseData>(create);
  static RpcTransactionInputVerboseData? _defaultInstance;
}

class RpcTransactionOutputVerboseData extends $pb.GeneratedMessage {
  factory RpcTransactionOutputVerboseData({
    $core.String? scriptPublicKeyType,
    $core.String? scriptPublicKeyAddress,
  }) {
    final result = create();
    if (scriptPublicKeyType != null)
      result.scriptPublicKeyType = scriptPublicKeyType;
    if (scriptPublicKeyAddress != null)
      result.scriptPublicKeyAddress = scriptPublicKeyAddress;
    return result;
  }

  RpcTransactionOutputVerboseData._();

  factory RpcTransactionOutputVerboseData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcTransactionOutputVerboseData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcTransactionOutputVerboseData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(5, _omitFieldNames ? '' : 'scriptPublicKeyType',
        protoName: 'scriptPublicKeyType')
    ..aOS(6, _omitFieldNames ? '' : 'scriptPublicKeyAddress',
        protoName: 'scriptPublicKeyAddress')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionOutputVerboseData clone() =>
      RpcTransactionOutputVerboseData()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionOutputVerboseData copyWith(
          void Function(RpcTransactionOutputVerboseData) updates) =>
      super.copyWith(
              (message) => updates(message as RpcTransactionOutputVerboseData))
          as RpcTransactionOutputVerboseData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcTransactionOutputVerboseData create() =>
      RpcTransactionOutputVerboseData._();
  @$core.override
  RpcTransactionOutputVerboseData createEmptyInstance() => create();
  static $pb.PbList<RpcTransactionOutputVerboseData> createRepeated() =>
      $pb.PbList<RpcTransactionOutputVerboseData>();
  @$core.pragma('dart2js:noInline')
  static RpcTransactionOutputVerboseData getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcTransactionOutputVerboseData>(
          create);
  static RpcTransactionOutputVerboseData? _defaultInstance;

  @$pb.TagNumber(5)
  $core.String get scriptPublicKeyType => $_getSZ(0);
  @$pb.TagNumber(5)
  set scriptPublicKeyType($core.String value) => $_setString(0, value);
  @$pb.TagNumber(5)
  $core.bool hasScriptPublicKeyType() => $_has(0);
  @$pb.TagNumber(5)
  void clearScriptPublicKeyType() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get scriptPublicKeyAddress => $_getSZ(1);
  @$pb.TagNumber(6)
  set scriptPublicKeyAddress($core.String value) => $_setString(1, value);
  @$pb.TagNumber(6)
  $core.bool hasScriptPublicKeyAddress() => $_has(1);
  @$pb.TagNumber(6)
  void clearScriptPublicKeyAddress() => $_clearField(6);
}

/// GetCurrentNetworkRequestMessage requests the network qdag is currently running against.
///
/// Possible networks are: Mainnet, Testnet, Simnet, Devnet
class GetCurrentNetworkRequestMessage extends $pb.GeneratedMessage {
  factory GetCurrentNetworkRequestMessage() => create();

  GetCurrentNetworkRequestMessage._();

  factory GetCurrentNetworkRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCurrentNetworkRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCurrentNetworkRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCurrentNetworkRequestMessage clone() =>
      GetCurrentNetworkRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCurrentNetworkRequestMessage copyWith(
          void Function(GetCurrentNetworkRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetCurrentNetworkRequestMessage))
          as GetCurrentNetworkRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCurrentNetworkRequestMessage create() =>
      GetCurrentNetworkRequestMessage._();
  @$core.override
  GetCurrentNetworkRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetCurrentNetworkRequestMessage> createRepeated() =>
      $pb.PbList<GetCurrentNetworkRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetCurrentNetworkRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCurrentNetworkRequestMessage>(
          create);
  static GetCurrentNetworkRequestMessage? _defaultInstance;
}

class GetCurrentNetworkResponseMessage extends $pb.GeneratedMessage {
  factory GetCurrentNetworkResponseMessage({
    $core.String? currentNetwork,
    RPCError? error,
  }) {
    final result = create();
    if (currentNetwork != null) result.currentNetwork = currentNetwork;
    if (error != null) result.error = error;
    return result;
  }

  GetCurrentNetworkResponseMessage._();

  factory GetCurrentNetworkResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCurrentNetworkResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCurrentNetworkResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'currentNetwork',
        protoName: 'currentNetwork')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCurrentNetworkResponseMessage clone() =>
      GetCurrentNetworkResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCurrentNetworkResponseMessage copyWith(
          void Function(GetCurrentNetworkResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetCurrentNetworkResponseMessage))
          as GetCurrentNetworkResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCurrentNetworkResponseMessage create() =>
      GetCurrentNetworkResponseMessage._();
  @$core.override
  GetCurrentNetworkResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetCurrentNetworkResponseMessage> createRepeated() =>
      $pb.PbList<GetCurrentNetworkResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetCurrentNetworkResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCurrentNetworkResponseMessage>(
          create);
  static GetCurrentNetworkResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get currentNetwork => $_getSZ(0);
  @$pb.TagNumber(1)
  set currentNetwork($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCurrentNetwork() => $_has(0);
  @$pb.TagNumber(1)
  void clearCurrentNetwork() => $_clearField(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// SubmitBlockRequestMessage requests to submit a block into the DAG.
/// Blocks are generally expected to have been generated using the getBlockTemplate call.
///
/// See: GetBlockTemplateRequestMessage
class SubmitBlockRequestMessage extends $pb.GeneratedMessage {
  factory SubmitBlockRequestMessage({
    RpcBlock? block,
    $core.bool? allowNonDAABlocks,
    $core.String? powHash,
  }) {
    final result = create();
    if (block != null) result.block = block;
    if (allowNonDAABlocks != null) result.allowNonDAABlocks = allowNonDAABlocks;
    if (powHash != null) result.powHash = powHash;
    return result;
  }

  SubmitBlockRequestMessage._();

  factory SubmitBlockRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SubmitBlockRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitBlockRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcBlock>(2, _omitFieldNames ? '' : 'block',
        subBuilder: RpcBlock.create)
    ..aOB(3, _omitFieldNames ? '' : 'allowNonDAABlocks',
        protoName: 'allowNonDAABlocks')
    ..aOS(4, _omitFieldNames ? '' : 'powHash', protoName: 'powHash')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitBlockRequestMessage clone() =>
      SubmitBlockRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitBlockRequestMessage copyWith(
          void Function(SubmitBlockRequestMessage) updates) =>
      super.copyWith((message) => updates(message as SubmitBlockRequestMessage))
          as SubmitBlockRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubmitBlockRequestMessage create() => SubmitBlockRequestMessage._();
  @$core.override
  SubmitBlockRequestMessage createEmptyInstance() => create();
  static $pb.PbList<SubmitBlockRequestMessage> createRepeated() =>
      $pb.PbList<SubmitBlockRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static SubmitBlockRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubmitBlockRequestMessage>(create);
  static SubmitBlockRequestMessage? _defaultInstance;

  @$pb.TagNumber(2)
  RpcBlock get block => $_getN(0);
  @$pb.TagNumber(2)
  set block(RpcBlock value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasBlock() => $_has(0);
  @$pb.TagNumber(2)
  void clearBlock() => $_clearField(2);
  @$pb.TagNumber(2)
  RpcBlock ensureBlock() => $_ensure(0);

  @$pb.TagNumber(3)
  $core.bool get allowNonDAABlocks => $_getBF(1);
  @$pb.TagNumber(3)
  set allowNonDAABlocks($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(3)
  $core.bool hasAllowNonDAABlocks() => $_has(1);
  @$pb.TagNumber(3)
  void clearAllowNonDAABlocks() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get powHash => $_getSZ(2);
  @$pb.TagNumber(4)
  set powHash($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasPowHash() => $_has(2);
  @$pb.TagNumber(4)
  void clearPowHash() => $_clearField(4);
}

class SubmitBlockResponseMessage extends $pb.GeneratedMessage {
  factory SubmitBlockResponseMessage({
    SubmitBlockResponseMessage_RejectReason? rejectReason,
    RPCError? error,
  }) {
    final result = create();
    if (rejectReason != null) result.rejectReason = rejectReason;
    if (error != null) result.error = error;
    return result;
  }

  SubmitBlockResponseMessage._();

  factory SubmitBlockResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SubmitBlockResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitBlockResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..e<SubmitBlockResponseMessage_RejectReason>(
        1, _omitFieldNames ? '' : 'rejectReason', $pb.PbFieldType.OE,
        protoName: 'rejectReason',
        defaultOrMaker: SubmitBlockResponseMessage_RejectReason.NONE,
        valueOf: SubmitBlockResponseMessage_RejectReason.valueOf,
        enumValues: SubmitBlockResponseMessage_RejectReason.values)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitBlockResponseMessage clone() =>
      SubmitBlockResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitBlockResponseMessage copyWith(
          void Function(SubmitBlockResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as SubmitBlockResponseMessage))
          as SubmitBlockResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubmitBlockResponseMessage create() => SubmitBlockResponseMessage._();
  @$core.override
  SubmitBlockResponseMessage createEmptyInstance() => create();
  static $pb.PbList<SubmitBlockResponseMessage> createRepeated() =>
      $pb.PbList<SubmitBlockResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static SubmitBlockResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubmitBlockResponseMessage>(create);
  static SubmitBlockResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  SubmitBlockResponseMessage_RejectReason get rejectReason => $_getN(0);
  @$pb.TagNumber(1)
  set rejectReason(SubmitBlockResponseMessage_RejectReason value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRejectReason() => $_has(0);
  @$pb.TagNumber(1)
  void clearRejectReason() => $_clearField(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetBlockTemplateRequestMessage requests a current block template.
/// Callers are expected to solve the block template and submit it using the submitBlock call
///
/// See: SubmitBlockRequestMessage
class GetBlockTemplateRequestMessage extends $pb.GeneratedMessage {
  factory GetBlockTemplateRequestMessage({
    $core.String? payAddress,
    $core.String? extraData,
  }) {
    final result = create();
    if (payAddress != null) result.payAddress = payAddress;
    if (extraData != null) result.extraData = extraData;
    return result;
  }

  GetBlockTemplateRequestMessage._();

  factory GetBlockTemplateRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockTemplateRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockTemplateRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'payAddress', protoName: 'payAddress')
    ..aOS(2, _omitFieldNames ? '' : 'extraData', protoName: 'extraData')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockTemplateRequestMessage clone() =>
      GetBlockTemplateRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockTemplateRequestMessage copyWith(
          void Function(GetBlockTemplateRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetBlockTemplateRequestMessage))
          as GetBlockTemplateRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockTemplateRequestMessage create() =>
      GetBlockTemplateRequestMessage._();
  @$core.override
  GetBlockTemplateRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockTemplateRequestMessage> createRepeated() =>
      $pb.PbList<GetBlockTemplateRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockTemplateRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockTemplateRequestMessage>(create);
  static GetBlockTemplateRequestMessage? _defaultInstance;

  /// Which quantumdag address should the coinbase block reward transaction pay into
  @$pb.TagNumber(1)
  $core.String get payAddress => $_getSZ(0);
  @$pb.TagNumber(1)
  set payAddress($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPayAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearPayAddress() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get extraData => $_getSZ(1);
  @$pb.TagNumber(2)
  set extraData($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExtraData() => $_has(1);
  @$pb.TagNumber(2)
  void clearExtraData() => $_clearField(2);
}

class GetBlockTemplateResponseMessage extends $pb.GeneratedMessage {
  factory GetBlockTemplateResponseMessage({
    $core.bool? isSynced,
    RpcBlock? block,
    RPCError? error,
  }) {
    final result = create();
    if (isSynced != null) result.isSynced = isSynced;
    if (block != null) result.block = block;
    if (error != null) result.error = error;
    return result;
  }

  GetBlockTemplateResponseMessage._();

  factory GetBlockTemplateResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockTemplateResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockTemplateResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOB(2, _omitFieldNames ? '' : 'isSynced', protoName: 'isSynced')
    ..aOM<RpcBlock>(3, _omitFieldNames ? '' : 'block',
        subBuilder: RpcBlock.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockTemplateResponseMessage clone() =>
      GetBlockTemplateResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockTemplateResponseMessage copyWith(
          void Function(GetBlockTemplateResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetBlockTemplateResponseMessage))
          as GetBlockTemplateResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockTemplateResponseMessage create() =>
      GetBlockTemplateResponseMessage._();
  @$core.override
  GetBlockTemplateResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockTemplateResponseMessage> createRepeated() =>
      $pb.PbList<GetBlockTemplateResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockTemplateResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockTemplateResponseMessage>(
          create);
  static GetBlockTemplateResponseMessage? _defaultInstance;

  /// Whether qdag thinks that it's synced.
  /// Callers are discouraged (but not forbidden) from solving blocks when qdag is not synced.
  /// That is because when qdag isn't in sync with the rest of the network there's a high
  /// chance the block will never be accepted, thus the solving effort would have been wasted.
  @$pb.TagNumber(2)
  $core.bool get isSynced => $_getBF(0);
  @$pb.TagNumber(2)
  set isSynced($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(2)
  $core.bool hasIsSynced() => $_has(0);
  @$pb.TagNumber(2)
  void clearIsSynced() => $_clearField(2);

  @$pb.TagNumber(3)
  RpcBlock get block => $_getN(1);
  @$pb.TagNumber(3)
  set block(RpcBlock value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBlock() => $_has(1);
  @$pb.TagNumber(3)
  void clearBlock() => $_clearField(3);
  @$pb.TagNumber(3)
  RpcBlock ensureBlock() => $_ensure(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(2);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(2);
}

/// NotifyBlockAddedRequestMessage registers this connection for blockAdded notifications.
///
/// See: BlockAddedNotificationMessage
class NotifyBlockAddedRequestMessage extends $pb.GeneratedMessage {
  factory NotifyBlockAddedRequestMessage() => create();

  NotifyBlockAddedRequestMessage._();

  factory NotifyBlockAddedRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyBlockAddedRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyBlockAddedRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyBlockAddedRequestMessage clone() =>
      NotifyBlockAddedRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyBlockAddedRequestMessage copyWith(
          void Function(NotifyBlockAddedRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as NotifyBlockAddedRequestMessage))
          as NotifyBlockAddedRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyBlockAddedRequestMessage create() =>
      NotifyBlockAddedRequestMessage._();
  @$core.override
  NotifyBlockAddedRequestMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyBlockAddedRequestMessage> createRepeated() =>
      $pb.PbList<NotifyBlockAddedRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyBlockAddedRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotifyBlockAddedRequestMessage>(create);
  static NotifyBlockAddedRequestMessage? _defaultInstance;
}

class NotifyBlockAddedResponseMessage extends $pb.GeneratedMessage {
  factory NotifyBlockAddedResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  NotifyBlockAddedResponseMessage._();

  factory NotifyBlockAddedResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyBlockAddedResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyBlockAddedResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyBlockAddedResponseMessage clone() =>
      NotifyBlockAddedResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyBlockAddedResponseMessage copyWith(
          void Function(NotifyBlockAddedResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as NotifyBlockAddedResponseMessage))
          as NotifyBlockAddedResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyBlockAddedResponseMessage create() =>
      NotifyBlockAddedResponseMessage._();
  @$core.override
  NotifyBlockAddedResponseMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyBlockAddedResponseMessage> createRepeated() =>
      $pb.PbList<NotifyBlockAddedResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyBlockAddedResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotifyBlockAddedResponseMessage>(
          create);
  static NotifyBlockAddedResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// BlockAddedNotificationMessage is sent whenever a blocks has been added (NOT accepted)
/// into the DAG.
///
/// See: NotifyBlockAddedRequestMessage
class BlockAddedNotificationMessage extends $pb.GeneratedMessage {
  factory BlockAddedNotificationMessage({
    RpcBlock? block,
  }) {
    final result = create();
    if (block != null) result.block = block;
    return result;
  }

  BlockAddedNotificationMessage._();

  factory BlockAddedNotificationMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BlockAddedNotificationMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BlockAddedNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcBlock>(3, _omitFieldNames ? '' : 'block',
        subBuilder: RpcBlock.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockAddedNotificationMessage clone() =>
      BlockAddedNotificationMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BlockAddedNotificationMessage copyWith(
          void Function(BlockAddedNotificationMessage) updates) =>
      super.copyWith(
              (message) => updates(message as BlockAddedNotificationMessage))
          as BlockAddedNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BlockAddedNotificationMessage create() =>
      BlockAddedNotificationMessage._();
  @$core.override
  BlockAddedNotificationMessage createEmptyInstance() => create();
  static $pb.PbList<BlockAddedNotificationMessage> createRepeated() =>
      $pb.PbList<BlockAddedNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static BlockAddedNotificationMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BlockAddedNotificationMessage>(create);
  static BlockAddedNotificationMessage? _defaultInstance;

  @$pb.TagNumber(3)
  RpcBlock get block => $_getN(0);
  @$pb.TagNumber(3)
  set block(RpcBlock value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBlock() => $_has(0);
  @$pb.TagNumber(3)
  void clearBlock() => $_clearField(3);
  @$pb.TagNumber(3)
  RpcBlock ensureBlock() => $_ensure(0);
}

/// GetPeerAddressesRequestMessage requests the list of known qdag addresses in the
/// current network. (mainnet, testnet, etc.)
class GetPeerAddressesRequestMessage extends $pb.GeneratedMessage {
  factory GetPeerAddressesRequestMessage() => create();

  GetPeerAddressesRequestMessage._();

  factory GetPeerAddressesRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPeerAddressesRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPeerAddressesRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPeerAddressesRequestMessage clone() =>
      GetPeerAddressesRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPeerAddressesRequestMessage copyWith(
          void Function(GetPeerAddressesRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetPeerAddressesRequestMessage))
          as GetPeerAddressesRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPeerAddressesRequestMessage create() =>
      GetPeerAddressesRequestMessage._();
  @$core.override
  GetPeerAddressesRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetPeerAddressesRequestMessage> createRepeated() =>
      $pb.PbList<GetPeerAddressesRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetPeerAddressesRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPeerAddressesRequestMessage>(create);
  static GetPeerAddressesRequestMessage? _defaultInstance;
}

class GetPeerAddressesResponseMessage extends $pb.GeneratedMessage {
  factory GetPeerAddressesResponseMessage({
    $core.Iterable<GetPeerAddressesKnownAddressMessage>? addresses,
    $core.Iterable<GetPeerAddressesKnownAddressMessage>? bannedAddresses,
    RPCError? error,
  }) {
    final result = create();
    if (addresses != null) result.addresses.addAll(addresses);
    if (bannedAddresses != null) result.bannedAddresses.addAll(bannedAddresses);
    if (error != null) result.error = error;
    return result;
  }

  GetPeerAddressesResponseMessage._();

  factory GetPeerAddressesResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPeerAddressesResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPeerAddressesResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<GetPeerAddressesKnownAddressMessage>(
        1, _omitFieldNames ? '' : 'addresses', $pb.PbFieldType.PM,
        subBuilder: GetPeerAddressesKnownAddressMessage.create)
    ..pc<GetPeerAddressesKnownAddressMessage>(
        2, _omitFieldNames ? '' : 'bannedAddresses', $pb.PbFieldType.PM,
        protoName: 'bannedAddresses',
        subBuilder: GetPeerAddressesKnownAddressMessage.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPeerAddressesResponseMessage clone() =>
      GetPeerAddressesResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPeerAddressesResponseMessage copyWith(
          void Function(GetPeerAddressesResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetPeerAddressesResponseMessage))
          as GetPeerAddressesResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPeerAddressesResponseMessage create() =>
      GetPeerAddressesResponseMessage._();
  @$core.override
  GetPeerAddressesResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetPeerAddressesResponseMessage> createRepeated() =>
      $pb.PbList<GetPeerAddressesResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetPeerAddressesResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPeerAddressesResponseMessage>(
          create);
  static GetPeerAddressesResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<GetPeerAddressesKnownAddressMessage> get addresses => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<GetPeerAddressesKnownAddressMessage> get bannedAddresses =>
      $_getList(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(2);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(2);
}

class GetPeerAddressesKnownAddressMessage extends $pb.GeneratedMessage {
  factory GetPeerAddressesKnownAddressMessage({
    $core.String? addr,
  }) {
    final result = create();
    if (addr != null) result.addr = addr;
    return result;
  }

  GetPeerAddressesKnownAddressMessage._();

  factory GetPeerAddressesKnownAddressMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPeerAddressesKnownAddressMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPeerAddressesKnownAddressMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Addr', protoName: 'Addr')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPeerAddressesKnownAddressMessage clone() =>
      GetPeerAddressesKnownAddressMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPeerAddressesKnownAddressMessage copyWith(
          void Function(GetPeerAddressesKnownAddressMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetPeerAddressesKnownAddressMessage))
          as GetPeerAddressesKnownAddressMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPeerAddressesKnownAddressMessage create() =>
      GetPeerAddressesKnownAddressMessage._();
  @$core.override
  GetPeerAddressesKnownAddressMessage createEmptyInstance() => create();
  static $pb.PbList<GetPeerAddressesKnownAddressMessage> createRepeated() =>
      $pb.PbList<GetPeerAddressesKnownAddressMessage>();
  @$core.pragma('dart2js:noInline')
  static GetPeerAddressesKnownAddressMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetPeerAddressesKnownAddressMessage>(create);
  static GetPeerAddressesKnownAddressMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get addr => $_getSZ(0);
  @$pb.TagNumber(1)
  set addr($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAddr() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddr() => $_clearField(1);
}

/// GetSelectedTipHashRequestMessage requests the hash of the current virtual's
/// selected parent.
class GetSelectedTipHashRequestMessage extends $pb.GeneratedMessage {
  factory GetSelectedTipHashRequestMessage() => create();

  GetSelectedTipHashRequestMessage._();

  factory GetSelectedTipHashRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetSelectedTipHashRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSelectedTipHashRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSelectedTipHashRequestMessage clone() =>
      GetSelectedTipHashRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSelectedTipHashRequestMessage copyWith(
          void Function(GetSelectedTipHashRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetSelectedTipHashRequestMessage))
          as GetSelectedTipHashRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetSelectedTipHashRequestMessage create() =>
      GetSelectedTipHashRequestMessage._();
  @$core.override
  GetSelectedTipHashRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetSelectedTipHashRequestMessage> createRepeated() =>
      $pb.PbList<GetSelectedTipHashRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetSelectedTipHashRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSelectedTipHashRequestMessage>(
          create);
  static GetSelectedTipHashRequestMessage? _defaultInstance;
}

class GetSelectedTipHashResponseMessage extends $pb.GeneratedMessage {
  factory GetSelectedTipHashResponseMessage({
    $core.String? selectedTipHash,
    RPCError? error,
  }) {
    final result = create();
    if (selectedTipHash != null) result.selectedTipHash = selectedTipHash;
    if (error != null) result.error = error;
    return result;
  }

  GetSelectedTipHashResponseMessage._();

  factory GetSelectedTipHashResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetSelectedTipHashResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSelectedTipHashResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'selectedTipHash',
        protoName: 'selectedTipHash')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSelectedTipHashResponseMessage clone() =>
      GetSelectedTipHashResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSelectedTipHashResponseMessage copyWith(
          void Function(GetSelectedTipHashResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetSelectedTipHashResponseMessage))
          as GetSelectedTipHashResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetSelectedTipHashResponseMessage create() =>
      GetSelectedTipHashResponseMessage._();
  @$core.override
  GetSelectedTipHashResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetSelectedTipHashResponseMessage> createRepeated() =>
      $pb.PbList<GetSelectedTipHashResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetSelectedTipHashResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSelectedTipHashResponseMessage>(
          create);
  static GetSelectedTipHashResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get selectedTipHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set selectedTipHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSelectedTipHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearSelectedTipHash() => $_clearField(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetMempoolEntryRequestMessage requests information about a specific transaction
/// in the mempool.
class GetMempoolEntryRequestMessage extends $pb.GeneratedMessage {
  factory GetMempoolEntryRequestMessage({
    $core.String? txId,
    $core.bool? includeOrphanPool,
    $core.bool? filterTransactionPool,
  }) {
    final result = create();
    if (txId != null) result.txId = txId;
    if (includeOrphanPool != null) result.includeOrphanPool = includeOrphanPool;
    if (filterTransactionPool != null)
      result.filterTransactionPool = filterTransactionPool;
    return result;
  }

  GetMempoolEntryRequestMessage._();

  factory GetMempoolEntryRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetMempoolEntryRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMempoolEntryRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'txId', protoName: 'txId')
    ..aOB(2, _omitFieldNames ? '' : 'includeOrphanPool',
        protoName: 'includeOrphanPool')
    ..aOB(3, _omitFieldNames ? '' : 'filterTransactionPool',
        protoName: 'filterTransactionPool')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntryRequestMessage clone() =>
      GetMempoolEntryRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntryRequestMessage copyWith(
          void Function(GetMempoolEntryRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetMempoolEntryRequestMessage))
          as GetMempoolEntryRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetMempoolEntryRequestMessage create() =>
      GetMempoolEntryRequestMessage._();
  @$core.override
  GetMempoolEntryRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetMempoolEntryRequestMessage> createRepeated() =>
      $pb.PbList<GetMempoolEntryRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetMempoolEntryRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMempoolEntryRequestMessage>(create);
  static GetMempoolEntryRequestMessage? _defaultInstance;

  /// The transaction's TransactionID.
  @$pb.TagNumber(1)
  $core.String get txId => $_getSZ(0);
  @$pb.TagNumber(1)
  set txId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTxId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTxId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeOrphanPool => $_getBF(1);
  @$pb.TagNumber(2)
  set includeOrphanPool($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeOrphanPool() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeOrphanPool() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get filterTransactionPool => $_getBF(2);
  @$pb.TagNumber(3)
  set filterTransactionPool($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFilterTransactionPool() => $_has(2);
  @$pb.TagNumber(3)
  void clearFilterTransactionPool() => $_clearField(3);
}

class GetMempoolEntryResponseMessage extends $pb.GeneratedMessage {
  factory GetMempoolEntryResponseMessage({
    MempoolEntry? entry,
    RPCError? error,
  }) {
    final result = create();
    if (entry != null) result.entry = entry;
    if (error != null) result.error = error;
    return result;
  }

  GetMempoolEntryResponseMessage._();

  factory GetMempoolEntryResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetMempoolEntryResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMempoolEntryResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<MempoolEntry>(1, _omitFieldNames ? '' : 'entry',
        subBuilder: MempoolEntry.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntryResponseMessage clone() =>
      GetMempoolEntryResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntryResponseMessage copyWith(
          void Function(GetMempoolEntryResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetMempoolEntryResponseMessage))
          as GetMempoolEntryResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetMempoolEntryResponseMessage create() =>
      GetMempoolEntryResponseMessage._();
  @$core.override
  GetMempoolEntryResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetMempoolEntryResponseMessage> createRepeated() =>
      $pb.PbList<GetMempoolEntryResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetMempoolEntryResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMempoolEntryResponseMessage>(create);
  static GetMempoolEntryResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  MempoolEntry get entry => $_getN(0);
  @$pb.TagNumber(1)
  set entry(MempoolEntry value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEntry() => $_has(0);
  @$pb.TagNumber(1)
  void clearEntry() => $_clearField(1);
  @$pb.TagNumber(1)
  MempoolEntry ensureEntry() => $_ensure(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetMempoolEntriesRequestMessage requests information about all the transactions
/// currently in the mempool.
class GetMempoolEntriesRequestMessage extends $pb.GeneratedMessage {
  factory GetMempoolEntriesRequestMessage({
    $core.bool? includeOrphanPool,
    $core.bool? filterTransactionPool,
  }) {
    final result = create();
    if (includeOrphanPool != null) result.includeOrphanPool = includeOrphanPool;
    if (filterTransactionPool != null)
      result.filterTransactionPool = filterTransactionPool;
    return result;
  }

  GetMempoolEntriesRequestMessage._();

  factory GetMempoolEntriesRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetMempoolEntriesRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMempoolEntriesRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'includeOrphanPool',
        protoName: 'includeOrphanPool')
    ..aOB(2, _omitFieldNames ? '' : 'filterTransactionPool',
        protoName: 'filterTransactionPool')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntriesRequestMessage clone() =>
      GetMempoolEntriesRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntriesRequestMessage copyWith(
          void Function(GetMempoolEntriesRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetMempoolEntriesRequestMessage))
          as GetMempoolEntriesRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetMempoolEntriesRequestMessage create() =>
      GetMempoolEntriesRequestMessage._();
  @$core.override
  GetMempoolEntriesRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetMempoolEntriesRequestMessage> createRepeated() =>
      $pb.PbList<GetMempoolEntriesRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetMempoolEntriesRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMempoolEntriesRequestMessage>(
          create);
  static GetMempoolEntriesRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeOrphanPool => $_getBF(0);
  @$pb.TagNumber(1)
  set includeOrphanPool($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeOrphanPool() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeOrphanPool() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get filterTransactionPool => $_getBF(1);
  @$pb.TagNumber(2)
  set filterTransactionPool($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFilterTransactionPool() => $_has(1);
  @$pb.TagNumber(2)
  void clearFilterTransactionPool() => $_clearField(2);
}

class GetMempoolEntriesResponseMessage extends $pb.GeneratedMessage {
  factory GetMempoolEntriesResponseMessage({
    $core.Iterable<MempoolEntry>? entries,
    RPCError? error,
  }) {
    final result = create();
    if (entries != null) result.entries.addAll(entries);
    if (error != null) result.error = error;
    return result;
  }

  GetMempoolEntriesResponseMessage._();

  factory GetMempoolEntriesResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetMempoolEntriesResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMempoolEntriesResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<MempoolEntry>(1, _omitFieldNames ? '' : 'entries', $pb.PbFieldType.PM,
        subBuilder: MempoolEntry.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntriesResponseMessage clone() =>
      GetMempoolEntriesResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntriesResponseMessage copyWith(
          void Function(GetMempoolEntriesResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetMempoolEntriesResponseMessage))
          as GetMempoolEntriesResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetMempoolEntriesResponseMessage create() =>
      GetMempoolEntriesResponseMessage._();
  @$core.override
  GetMempoolEntriesResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetMempoolEntriesResponseMessage> createRepeated() =>
      $pb.PbList<GetMempoolEntriesResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetMempoolEntriesResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMempoolEntriesResponseMessage>(
          create);
  static GetMempoolEntriesResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<MempoolEntry> get entries => $_getList(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

class MempoolEntry extends $pb.GeneratedMessage {
  factory MempoolEntry({
    $fixnum.Int64? fee,
    RpcTransaction? transaction,
    $core.bool? isOrphan,
  }) {
    final result = create();
    if (fee != null) result.fee = fee;
    if (transaction != null) result.transaction = transaction;
    if (isOrphan != null) result.isOrphan = isOrphan;
    return result;
  }

  MempoolEntry._();

  factory MempoolEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MempoolEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MempoolEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'fee', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RpcTransaction>(3, _omitFieldNames ? '' : 'transaction',
        subBuilder: RpcTransaction.create)
    ..aOB(4, _omitFieldNames ? '' : 'isOrphan', protoName: 'isOrphan')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MempoolEntry clone() => MempoolEntry()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MempoolEntry copyWith(void Function(MempoolEntry) updates) =>
      super.copyWith((message) => updates(message as MempoolEntry))
          as MempoolEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MempoolEntry create() => MempoolEntry._();
  @$core.override
  MempoolEntry createEmptyInstance() => create();
  static $pb.PbList<MempoolEntry> createRepeated() =>
      $pb.PbList<MempoolEntry>();
  @$core.pragma('dart2js:noInline')
  static MempoolEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MempoolEntry>(create);
  static MempoolEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get fee => $_getI64(0);
  @$pb.TagNumber(1)
  set fee($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFee() => $_has(0);
  @$pb.TagNumber(1)
  void clearFee() => $_clearField(1);

  @$pb.TagNumber(3)
  RpcTransaction get transaction => $_getN(1);
  @$pb.TagNumber(3)
  set transaction(RpcTransaction value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTransaction() => $_has(1);
  @$pb.TagNumber(3)
  void clearTransaction() => $_clearField(3);
  @$pb.TagNumber(3)
  RpcTransaction ensureTransaction() => $_ensure(1);

  @$pb.TagNumber(4)
  $core.bool get isOrphan => $_getBF(2);
  @$pb.TagNumber(4)
  set isOrphan($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(4)
  $core.bool hasIsOrphan() => $_has(2);
  @$pb.TagNumber(4)
  void clearIsOrphan() => $_clearField(4);
}

/// GetConnectedPeerInfoRequestMessage requests information about all the p2p peers
/// currently connected to this qdag.
class GetConnectedPeerInfoRequestMessage extends $pb.GeneratedMessage {
  factory GetConnectedPeerInfoRequestMessage() => create();

  GetConnectedPeerInfoRequestMessage._();

  factory GetConnectedPeerInfoRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetConnectedPeerInfoRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetConnectedPeerInfoRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConnectedPeerInfoRequestMessage clone() =>
      GetConnectedPeerInfoRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConnectedPeerInfoRequestMessage copyWith(
          void Function(GetConnectedPeerInfoRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetConnectedPeerInfoRequestMessage))
          as GetConnectedPeerInfoRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetConnectedPeerInfoRequestMessage create() =>
      GetConnectedPeerInfoRequestMessage._();
  @$core.override
  GetConnectedPeerInfoRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetConnectedPeerInfoRequestMessage> createRepeated() =>
      $pb.PbList<GetConnectedPeerInfoRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetConnectedPeerInfoRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetConnectedPeerInfoRequestMessage>(
          create);
  static GetConnectedPeerInfoRequestMessage? _defaultInstance;
}

class GetConnectedPeerInfoResponseMessage extends $pb.GeneratedMessage {
  factory GetConnectedPeerInfoResponseMessage({
    $core.Iterable<GetConnectedPeerInfoMessage>? infos,
    RPCError? error,
  }) {
    final result = create();
    if (infos != null) result.infos.addAll(infos);
    if (error != null) result.error = error;
    return result;
  }

  GetConnectedPeerInfoResponseMessage._();

  factory GetConnectedPeerInfoResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetConnectedPeerInfoResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetConnectedPeerInfoResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<GetConnectedPeerInfoMessage>(
        1, _omitFieldNames ? '' : 'infos', $pb.PbFieldType.PM,
        subBuilder: GetConnectedPeerInfoMessage.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConnectedPeerInfoResponseMessage clone() =>
      GetConnectedPeerInfoResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConnectedPeerInfoResponseMessage copyWith(
          void Function(GetConnectedPeerInfoResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetConnectedPeerInfoResponseMessage))
          as GetConnectedPeerInfoResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetConnectedPeerInfoResponseMessage create() =>
      GetConnectedPeerInfoResponseMessage._();
  @$core.override
  GetConnectedPeerInfoResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetConnectedPeerInfoResponseMessage> createRepeated() =>
      $pb.PbList<GetConnectedPeerInfoResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetConnectedPeerInfoResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetConnectedPeerInfoResponseMessage>(create);
  static GetConnectedPeerInfoResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<GetConnectedPeerInfoMessage> get infos => $_getList(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

class GetConnectedPeerInfoMessage extends $pb.GeneratedMessage {
  factory GetConnectedPeerInfoMessage({
    $core.String? id,
    $core.String? address,
    $fixnum.Int64? lastPingDuration,
    $core.bool? isOutbound,
    $fixnum.Int64? timeOffset,
    $core.String? userAgent,
    $core.int? advertisedProtocolVersion,
    $fixnum.Int64? timeConnected,
    $core.bool? isIbdPeer,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (address != null) result.address = address;
    if (lastPingDuration != null) result.lastPingDuration = lastPingDuration;
    if (isOutbound != null) result.isOutbound = isOutbound;
    if (timeOffset != null) result.timeOffset = timeOffset;
    if (userAgent != null) result.userAgent = userAgent;
    if (advertisedProtocolVersion != null)
      result.advertisedProtocolVersion = advertisedProtocolVersion;
    if (timeConnected != null) result.timeConnected = timeConnected;
    if (isIbdPeer != null) result.isIbdPeer = isIbdPeer;
    return result;
  }

  GetConnectedPeerInfoMessage._();

  factory GetConnectedPeerInfoMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetConnectedPeerInfoMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetConnectedPeerInfoMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'address')
    ..aInt64(3, _omitFieldNames ? '' : 'lastPingDuration',
        protoName: 'lastPingDuration')
    ..aOB(6, _omitFieldNames ? '' : 'isOutbound', protoName: 'isOutbound')
    ..aInt64(7, _omitFieldNames ? '' : 'timeOffset', protoName: 'timeOffset')
    ..aOS(8, _omitFieldNames ? '' : 'userAgent', protoName: 'userAgent')
    ..a<$core.int>(9, _omitFieldNames ? '' : 'advertisedProtocolVersion',
        $pb.PbFieldType.OU3,
        protoName: 'advertisedProtocolVersion')
    ..aInt64(10, _omitFieldNames ? '' : 'timeConnected',
        protoName: 'timeConnected')
    ..aOB(11, _omitFieldNames ? '' : 'isIbdPeer', protoName: 'isIbdPeer')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConnectedPeerInfoMessage clone() =>
      GetConnectedPeerInfoMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetConnectedPeerInfoMessage copyWith(
          void Function(GetConnectedPeerInfoMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetConnectedPeerInfoMessage))
          as GetConnectedPeerInfoMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetConnectedPeerInfoMessage create() =>
      GetConnectedPeerInfoMessage._();
  @$core.override
  GetConnectedPeerInfoMessage createEmptyInstance() => create();
  static $pb.PbList<GetConnectedPeerInfoMessage> createRepeated() =>
      $pb.PbList<GetConnectedPeerInfoMessage>();
  @$core.pragma('dart2js:noInline')
  static GetConnectedPeerInfoMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetConnectedPeerInfoMessage>(create);
  static GetConnectedPeerInfoMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get address => $_getSZ(1);
  @$pb.TagNumber(2)
  set address($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAddress() => $_has(1);
  @$pb.TagNumber(2)
  void clearAddress() => $_clearField(2);

  /// How long did the last ping/pong exchange take
  @$pb.TagNumber(3)
  $fixnum.Int64 get lastPingDuration => $_getI64(2);
  @$pb.TagNumber(3)
  set lastPingDuration($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLastPingDuration() => $_has(2);
  @$pb.TagNumber(3)
  void clearLastPingDuration() => $_clearField(3);

  /// Whether this qdag initiated the connection
  @$pb.TagNumber(6)
  $core.bool get isOutbound => $_getBF(3);
  @$pb.TagNumber(6)
  set isOutbound($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(6)
  $core.bool hasIsOutbound() => $_has(3);
  @$pb.TagNumber(6)
  void clearIsOutbound() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get timeOffset => $_getI64(4);
  @$pb.TagNumber(7)
  set timeOffset($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(7)
  $core.bool hasTimeOffset() => $_has(4);
  @$pb.TagNumber(7)
  void clearTimeOffset() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get userAgent => $_getSZ(5);
  @$pb.TagNumber(8)
  set userAgent($core.String value) => $_setString(5, value);
  @$pb.TagNumber(8)
  $core.bool hasUserAgent() => $_has(5);
  @$pb.TagNumber(8)
  void clearUserAgent() => $_clearField(8);

  /// The protocol version that this peer claims to support
  @$pb.TagNumber(9)
  $core.int get advertisedProtocolVersion => $_getIZ(6);
  @$pb.TagNumber(9)
  set advertisedProtocolVersion($core.int value) =>
      $_setUnsignedInt32(6, value);
  @$pb.TagNumber(9)
  $core.bool hasAdvertisedProtocolVersion() => $_has(6);
  @$pb.TagNumber(9)
  void clearAdvertisedProtocolVersion() => $_clearField(9);

  /// The timestamp of when this peer connected to this qdag
  @$pb.TagNumber(10)
  $fixnum.Int64 get timeConnected => $_getI64(7);
  @$pb.TagNumber(10)
  set timeConnected($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(10)
  $core.bool hasTimeConnected() => $_has(7);
  @$pb.TagNumber(10)
  void clearTimeConnected() => $_clearField(10);

  /// Whether this peer is the IBD peer (if IBD is running)
  @$pb.TagNumber(11)
  $core.bool get isIbdPeer => $_getBF(8);
  @$pb.TagNumber(11)
  set isIbdPeer($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(11)
  $core.bool hasIsIbdPeer() => $_has(8);
  @$pb.TagNumber(11)
  void clearIsIbdPeer() => $_clearField(11);
}

/// AddPeerRequestMessage adds a peer to qdag's outgoing connection list.
/// This will, in most cases, result in qdag connecting to said peer.
class AddPeerRequestMessage extends $pb.GeneratedMessage {
  factory AddPeerRequestMessage({
    $core.String? address,
    $core.bool? isPermanent,
  }) {
    final result = create();
    if (address != null) result.address = address;
    if (isPermanent != null) result.isPermanent = isPermanent;
    return result;
  }

  AddPeerRequestMessage._();

  factory AddPeerRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AddPeerRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddPeerRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'address')
    ..aOB(2, _omitFieldNames ? '' : 'isPermanent', protoName: 'isPermanent')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddPeerRequestMessage clone() =>
      AddPeerRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddPeerRequestMessage copyWith(
          void Function(AddPeerRequestMessage) updates) =>
      super.copyWith((message) => updates(message as AddPeerRequestMessage))
          as AddPeerRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddPeerRequestMessage create() => AddPeerRequestMessage._();
  @$core.override
  AddPeerRequestMessage createEmptyInstance() => create();
  static $pb.PbList<AddPeerRequestMessage> createRepeated() =>
      $pb.PbList<AddPeerRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static AddPeerRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddPeerRequestMessage>(create);
  static AddPeerRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get address => $_getSZ(0);
  @$pb.TagNumber(1)
  set address($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddress() => $_clearField(1);

  /// Whether to keep attempting to connect to this peer after disconnection
  @$pb.TagNumber(2)
  $core.bool get isPermanent => $_getBF(1);
  @$pb.TagNumber(2)
  set isPermanent($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsPermanent() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsPermanent() => $_clearField(2);
}

class AddPeerResponseMessage extends $pb.GeneratedMessage {
  factory AddPeerResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  AddPeerResponseMessage._();

  factory AddPeerResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AddPeerResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddPeerResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddPeerResponseMessage clone() =>
      AddPeerResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddPeerResponseMessage copyWith(
          void Function(AddPeerResponseMessage) updates) =>
      super.copyWith((message) => updates(message as AddPeerResponseMessage))
          as AddPeerResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddPeerResponseMessage create() => AddPeerResponseMessage._();
  @$core.override
  AddPeerResponseMessage createEmptyInstance() => create();
  static $pb.PbList<AddPeerResponseMessage> createRepeated() =>
      $pb.PbList<AddPeerResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static AddPeerResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddPeerResponseMessage>(create);
  static AddPeerResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// SubmitTransactionRequestMessage submits a transaction to the mempool
class SubmitTransactionRequestMessage extends $pb.GeneratedMessage {
  factory SubmitTransactionRequestMessage({
    RpcTransaction? transaction,
    $core.bool? allowOrphan,
    $core.bool? isHighPriority,
  }) {
    final result = create();
    if (transaction != null) result.transaction = transaction;
    if (allowOrphan != null) result.allowOrphan = allowOrphan;
    if (isHighPriority != null) result.isHighPriority = isHighPriority;
    return result;
  }

  SubmitTransactionRequestMessage._();

  factory SubmitTransactionRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SubmitTransactionRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitTransactionRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcTransaction>(1, _omitFieldNames ? '' : 'transaction',
        subBuilder: RpcTransaction.create)
    ..aOB(2, _omitFieldNames ? '' : 'allowOrphan', protoName: 'allowOrphan')
    ..aOB(3, _omitFieldNames ? '' : 'isHighPriority',
        protoName: 'isHighPriority')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTransactionRequestMessage clone() =>
      SubmitTransactionRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTransactionRequestMessage copyWith(
          void Function(SubmitTransactionRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as SubmitTransactionRequestMessage))
          as SubmitTransactionRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubmitTransactionRequestMessage create() =>
      SubmitTransactionRequestMessage._();
  @$core.override
  SubmitTransactionRequestMessage createEmptyInstance() => create();
  static $pb.PbList<SubmitTransactionRequestMessage> createRepeated() =>
      $pb.PbList<SubmitTransactionRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static SubmitTransactionRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubmitTransactionRequestMessage>(
          create);
  static SubmitTransactionRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  RpcTransaction get transaction => $_getN(0);
  @$pb.TagNumber(1)
  set transaction(RpcTransaction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTransaction() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransaction() => $_clearField(1);
  @$pb.TagNumber(1)
  RpcTransaction ensureTransaction() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get allowOrphan => $_getBF(1);
  @$pb.TagNumber(2)
  set allowOrphan($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAllowOrphan() => $_has(1);
  @$pb.TagNumber(2)
  void clearAllowOrphan() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isHighPriority => $_getBF(2);
  @$pb.TagNumber(3)
  set isHighPriority($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsHighPriority() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsHighPriority() => $_clearField(3);
}

class SubmitTransactionResponseMessage extends $pb.GeneratedMessage {
  factory SubmitTransactionResponseMessage({
    $core.String? transactionId,
    RPCError? error,
  }) {
    final result = create();
    if (transactionId != null) result.transactionId = transactionId;
    if (error != null) result.error = error;
    return result;
  }

  SubmitTransactionResponseMessage._();

  factory SubmitTransactionResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SubmitTransactionResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitTransactionResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'transactionId', protoName: 'transactionId')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTransactionResponseMessage clone() =>
      SubmitTransactionResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTransactionResponseMessage copyWith(
          void Function(SubmitTransactionResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as SubmitTransactionResponseMessage))
          as SubmitTransactionResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubmitTransactionResponseMessage create() =>
      SubmitTransactionResponseMessage._();
  @$core.override
  SubmitTransactionResponseMessage createEmptyInstance() => create();
  static $pb.PbList<SubmitTransactionResponseMessage> createRepeated() =>
      $pb.PbList<SubmitTransactionResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static SubmitTransactionResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubmitTransactionResponseMessage>(
          create);
  static SubmitTransactionResponseMessage? _defaultInstance;

  /// The transaction ID of the submitted transaction
  @$pb.TagNumber(1)
  $core.String get transactionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set transactionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTransactionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransactionId() => $_clearField(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// SubmitTransactionReplacementRequestMessage submits a replacement transaction to the mempool.
/// If the transaction conflicts with an existing mempool transaction, it may replace it if it pays a higher fee.
class SubmitTransactionReplacementRequestMessage extends $pb.GeneratedMessage {
  factory SubmitTransactionReplacementRequestMessage({
    RpcTransaction? transaction,
    $core.bool? isHighPriority,
  }) {
    final result = create();
    if (transaction != null) result.transaction = transaction;
    if (isHighPriority != null) result.isHighPriority = isHighPriority;
    return result;
  }

  SubmitTransactionReplacementRequestMessage._();

  factory SubmitTransactionReplacementRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SubmitTransactionReplacementRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitTransactionReplacementRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcTransaction>(1, _omitFieldNames ? '' : 'transaction',
        subBuilder: RpcTransaction.create)
    ..aOB(2, _omitFieldNames ? '' : 'isHighPriority',
        protoName: 'isHighPriority')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTransactionReplacementRequestMessage clone() =>
      SubmitTransactionReplacementRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTransactionReplacementRequestMessage copyWith(
          void Function(SubmitTransactionReplacementRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as SubmitTransactionReplacementRequestMessage))
          as SubmitTransactionReplacementRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubmitTransactionReplacementRequestMessage create() =>
      SubmitTransactionReplacementRequestMessage._();
  @$core.override
  SubmitTransactionReplacementRequestMessage createEmptyInstance() => create();
  static $pb.PbList<SubmitTransactionReplacementRequestMessage>
      createRepeated() =>
          $pb.PbList<SubmitTransactionReplacementRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static SubmitTransactionReplacementRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          SubmitTransactionReplacementRequestMessage>(create);
  static SubmitTransactionReplacementRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  RpcTransaction get transaction => $_getN(0);
  @$pb.TagNumber(1)
  set transaction(RpcTransaction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTransaction() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransaction() => $_clearField(1);
  @$pb.TagNumber(1)
  RpcTransaction ensureTransaction() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get isHighPriority => $_getBF(1);
  @$pb.TagNumber(2)
  set isHighPriority($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsHighPriority() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsHighPriority() => $_clearField(2);
}

class SubmitTransactionReplacementResponseMessage extends $pb.GeneratedMessage {
  factory SubmitTransactionReplacementResponseMessage({
    $core.String? transactionId,
    RpcTransaction? replacedTransaction,
    RPCError? error,
  }) {
    final result = create();
    if (transactionId != null) result.transactionId = transactionId;
    if (replacedTransaction != null)
      result.replacedTransaction = replacedTransaction;
    if (error != null) result.error = error;
    return result;
  }

  SubmitTransactionReplacementResponseMessage._();

  factory SubmitTransactionReplacementResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SubmitTransactionReplacementResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubmitTransactionReplacementResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'transactionId', protoName: 'transactionId')
    ..aOM<RpcTransaction>(2, _omitFieldNames ? '' : 'replacedTransaction',
        protoName: 'replacedTransaction', subBuilder: RpcTransaction.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTransactionReplacementResponseMessage clone() =>
      SubmitTransactionReplacementResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubmitTransactionReplacementResponseMessage copyWith(
          void Function(SubmitTransactionReplacementResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as SubmitTransactionReplacementResponseMessage))
          as SubmitTransactionReplacementResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubmitTransactionReplacementResponseMessage create() =>
      SubmitTransactionReplacementResponseMessage._();
  @$core.override
  SubmitTransactionReplacementResponseMessage createEmptyInstance() => create();
  static $pb.PbList<SubmitTransactionReplacementResponseMessage>
      createRepeated() =>
          $pb.PbList<SubmitTransactionReplacementResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static SubmitTransactionReplacementResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          SubmitTransactionReplacementResponseMessage>(create);
  static SubmitTransactionReplacementResponseMessage? _defaultInstance;

  /// The transaction ID of the submitted transaction
  @$pb.TagNumber(1)
  $core.String get transactionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set transactionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTransactionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransactionId() => $_clearField(1);

  /// The replaced transaction (if any). Filled only on successful replacement.
  @$pb.TagNumber(2)
  RpcTransaction get replacedTransaction => $_getN(1);
  @$pb.TagNumber(2)
  set replacedTransaction(RpcTransaction value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReplacedTransaction() => $_has(1);
  @$pb.TagNumber(2)
  void clearReplacedTransaction() => $_clearField(2);
  @$pb.TagNumber(2)
  RpcTransaction ensureReplacedTransaction() => $_ensure(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(2);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(2);
}

/// NotifyVirtualSelectedParentChainChangedRequestMessage registers this connection for virtualSelectedParentChainChanged notifications.
///
/// See: VirtualSelectedParentChainChangedNotificationMessage
class NotifyVirtualSelectedParentChainChangedRequestMessage
    extends $pb.GeneratedMessage {
  factory NotifyVirtualSelectedParentChainChangedRequestMessage({
    $core.bool? includeAcceptedTransactionIds,
  }) {
    final result = create();
    if (includeAcceptedTransactionIds != null)
      result.includeAcceptedTransactionIds = includeAcceptedTransactionIds;
    return result;
  }

  NotifyVirtualSelectedParentChainChangedRequestMessage._();

  factory NotifyVirtualSelectedParentChainChangedRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyVirtualSelectedParentChainChangedRequestMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'NotifyVirtualSelectedParentChainChangedRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'includeAcceptedTransactionIds',
        protoName: 'includeAcceptedTransactionIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualSelectedParentChainChangedRequestMessage clone() =>
      NotifyVirtualSelectedParentChainChangedRequestMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualSelectedParentChainChangedRequestMessage copyWith(
          void Function(NotifyVirtualSelectedParentChainChangedRequestMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as NotifyVirtualSelectedParentChainChangedRequestMessage))
          as NotifyVirtualSelectedParentChainChangedRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyVirtualSelectedParentChainChangedRequestMessage create() =>
      NotifyVirtualSelectedParentChainChangedRequestMessage._();
  @$core.override
  NotifyVirtualSelectedParentChainChangedRequestMessage createEmptyInstance() =>
      create();
  static $pb.PbList<NotifyVirtualSelectedParentChainChangedRequestMessage>
      createRepeated() =>
          $pb.PbList<NotifyVirtualSelectedParentChainChangedRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyVirtualSelectedParentChainChangedRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyVirtualSelectedParentChainChangedRequestMessage>(create);
  static NotifyVirtualSelectedParentChainChangedRequestMessage?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeAcceptedTransactionIds => $_getBF(0);
  @$pb.TagNumber(1)
  set includeAcceptedTransactionIds($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeAcceptedTransactionIds() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeAcceptedTransactionIds() => $_clearField(1);
}

class NotifyVirtualSelectedParentChainChangedResponseMessage
    extends $pb.GeneratedMessage {
  factory NotifyVirtualSelectedParentChainChangedResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  NotifyVirtualSelectedParentChainChangedResponseMessage._();

  factory NotifyVirtualSelectedParentChainChangedResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyVirtualSelectedParentChainChangedResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'NotifyVirtualSelectedParentChainChangedResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualSelectedParentChainChangedResponseMessage clone() =>
      NotifyVirtualSelectedParentChainChangedResponseMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualSelectedParentChainChangedResponseMessage copyWith(
          void Function(NotifyVirtualSelectedParentChainChangedResponseMessage)
              updates) =>
      super.copyWith((message) => updates(message
              as NotifyVirtualSelectedParentChainChangedResponseMessage))
          as NotifyVirtualSelectedParentChainChangedResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyVirtualSelectedParentChainChangedResponseMessage create() =>
      NotifyVirtualSelectedParentChainChangedResponseMessage._();
  @$core.override
  NotifyVirtualSelectedParentChainChangedResponseMessage
      createEmptyInstance() => create();
  static $pb.PbList<NotifyVirtualSelectedParentChainChangedResponseMessage>
      createRepeated() =>
          $pb.PbList<NotifyVirtualSelectedParentChainChangedResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyVirtualSelectedParentChainChangedResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyVirtualSelectedParentChainChangedResponseMessage>(create);
  static NotifyVirtualSelectedParentChainChangedResponseMessage?
      _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// VirtualSelectedParentChainChangedNotificationMessage is sent whenever the DAG's selected parent
/// chain had changed.
///
/// See: NotifyVirtualSelectedParentChainChangedRequestMessage
class VirtualSelectedParentChainChangedNotificationMessage
    extends $pb.GeneratedMessage {
  factory VirtualSelectedParentChainChangedNotificationMessage({
    $core.Iterable<$core.String>? removedChainBlockHashes,
    $core.Iterable<AcceptedTransactionIds>? acceptedTransactionIds,
    $core.Iterable<$core.String>? addedChainBlockHashes,
  }) {
    final result = create();
    if (removedChainBlockHashes != null)
      result.removedChainBlockHashes.addAll(removedChainBlockHashes);
    if (acceptedTransactionIds != null)
      result.acceptedTransactionIds.addAll(acceptedTransactionIds);
    if (addedChainBlockHashes != null)
      result.addedChainBlockHashes.addAll(addedChainBlockHashes);
    return result;
  }

  VirtualSelectedParentChainChangedNotificationMessage._();

  factory VirtualSelectedParentChainChangedNotificationMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VirtualSelectedParentChainChangedNotificationMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'VirtualSelectedParentChainChangedNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'removedChainBlockHashes',
        protoName: 'removedChainBlockHashes')
    ..pc<AcceptedTransactionIds>(
        2, _omitFieldNames ? '' : 'acceptedTransactionIds', $pb.PbFieldType.PM,
        protoName: 'acceptedTransactionIds',
        subBuilder: AcceptedTransactionIds.create)
    ..pPS(3, _omitFieldNames ? '' : 'addedChainBlockHashes',
        protoName: 'addedChainBlockHashes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VirtualSelectedParentChainChangedNotificationMessage clone() =>
      VirtualSelectedParentChainChangedNotificationMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VirtualSelectedParentChainChangedNotificationMessage copyWith(
          void Function(VirtualSelectedParentChainChangedNotificationMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as VirtualSelectedParentChainChangedNotificationMessage))
          as VirtualSelectedParentChainChangedNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VirtualSelectedParentChainChangedNotificationMessage create() =>
      VirtualSelectedParentChainChangedNotificationMessage._();
  @$core.override
  VirtualSelectedParentChainChangedNotificationMessage createEmptyInstance() =>
      create();
  static $pb.PbList<VirtualSelectedParentChainChangedNotificationMessage>
      createRepeated() =>
          $pb.PbList<VirtualSelectedParentChainChangedNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static VirtualSelectedParentChainChangedNotificationMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          VirtualSelectedParentChainChangedNotificationMessage>(create);
  static VirtualSelectedParentChainChangedNotificationMessage? _defaultInstance;

  /// The chain blocks that were removed, in high-to-low order
  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get removedChainBlockHashes => $_getList(0);

  /// Will be filled only if `includeAcceptedTransactionIds = true` in the notify request.
  @$pb.TagNumber(2)
  $pb.PbList<AcceptedTransactionIds> get acceptedTransactionIds => $_getList(1);

  /// The chain blocks that were added, in low-to-high order
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get addedChainBlockHashes => $_getList(2);
}

/// GetBlockRequestMessage requests information about a specific block
class GetBlockRequestMessage extends $pb.GeneratedMessage {
  factory GetBlockRequestMessage({
    $core.String? hash,
    $core.bool? includeTransactions,
  }) {
    final result = create();
    if (hash != null) result.hash = hash;
    if (includeTransactions != null)
      result.includeTransactions = includeTransactions;
    return result;
  }

  GetBlockRequestMessage._();

  factory GetBlockRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'hash')
    ..aOB(3, _omitFieldNames ? '' : 'includeTransactions',
        protoName: 'includeTransactions')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockRequestMessage clone() =>
      GetBlockRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockRequestMessage copyWith(
          void Function(GetBlockRequestMessage) updates) =>
      super.copyWith((message) => updates(message as GetBlockRequestMessage))
          as GetBlockRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockRequestMessage create() => GetBlockRequestMessage._();
  @$core.override
  GetBlockRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockRequestMessage> createRepeated() =>
      $pb.PbList<GetBlockRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockRequestMessage>(create);
  static GetBlockRequestMessage? _defaultInstance;

  /// The hash of the requested block
  @$pb.TagNumber(1)
  $core.String get hash => $_getSZ(0);
  @$pb.TagNumber(1)
  set hash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHash() => $_clearField(1);

  /// Whether to include transaction data in the response
  @$pb.TagNumber(3)
  $core.bool get includeTransactions => $_getBF(1);
  @$pb.TagNumber(3)
  set includeTransactions($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludeTransactions() => $_has(1);
  @$pb.TagNumber(3)
  void clearIncludeTransactions() => $_clearField(3);
}

class GetBlockResponseMessage extends $pb.GeneratedMessage {
  factory GetBlockResponseMessage({
    RpcBlock? block,
    RPCError? error,
  }) {
    final result = create();
    if (block != null) result.block = block;
    if (error != null) result.error = error;
    return result;
  }

  GetBlockResponseMessage._();

  factory GetBlockResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcBlock>(3, _omitFieldNames ? '' : 'block',
        subBuilder: RpcBlock.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockResponseMessage clone() =>
      GetBlockResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockResponseMessage copyWith(
          void Function(GetBlockResponseMessage) updates) =>
      super.copyWith((message) => updates(message as GetBlockResponseMessage))
          as GetBlockResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockResponseMessage create() => GetBlockResponseMessage._();
  @$core.override
  GetBlockResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockResponseMessage> createRepeated() =>
      $pb.PbList<GetBlockResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockResponseMessage>(create);
  static GetBlockResponseMessage? _defaultInstance;

  @$pb.TagNumber(3)
  RpcBlock get block => $_getN(0);
  @$pb.TagNumber(3)
  set block(RpcBlock value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBlock() => $_has(0);
  @$pb.TagNumber(3)
  void clearBlock() => $_clearField(3);
  @$pb.TagNumber(3)
  RpcBlock ensureBlock() => $_ensure(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetBlockByTransactionIDRequestMessage requests information about a block containing a specific transaction
class GetBlockByTransactionIDRequestMessage extends $pb.GeneratedMessage {
  factory GetBlockByTransactionIDRequestMessage({
    $core.String? transactionId,
    $core.bool? includeTransactions,
  }) {
    final result = create();
    if (transactionId != null) result.transactionId = transactionId;
    if (includeTransactions != null)
      result.includeTransactions = includeTransactions;
    return result;
  }

  GetBlockByTransactionIDRequestMessage._();

  factory GetBlockByTransactionIDRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockByTransactionIDRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockByTransactionIDRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'transactionId', protoName: 'transactionId')
    ..aOB(2, _omitFieldNames ? '' : 'includeTransactions',
        protoName: 'includeTransactions')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockByTransactionIDRequestMessage clone() =>
      GetBlockByTransactionIDRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockByTransactionIDRequestMessage copyWith(
          void Function(GetBlockByTransactionIDRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetBlockByTransactionIDRequestMessage))
          as GetBlockByTransactionIDRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockByTransactionIDRequestMessage create() =>
      GetBlockByTransactionIDRequestMessage._();
  @$core.override
  GetBlockByTransactionIDRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockByTransactionIDRequestMessage> createRepeated() =>
      $pb.PbList<GetBlockByTransactionIDRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockByTransactionIDRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetBlockByTransactionIDRequestMessage>(create);
  static GetBlockByTransactionIDRequestMessage? _defaultInstance;

  /// The transaction ID to search for
  @$pb.TagNumber(1)
  $core.String get transactionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set transactionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTransactionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransactionId() => $_clearField(1);

  /// Whether to include transaction data in the response
  @$pb.TagNumber(2)
  $core.bool get includeTransactions => $_getBF(1);
  @$pb.TagNumber(2)
  set includeTransactions($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeTransactions() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeTransactions() => $_clearField(2);
}

class GetBlockByTransactionIDResponseMessage extends $pb.GeneratedMessage {
  factory GetBlockByTransactionIDResponseMessage({
    RpcBlock? block,
    RPCError? error,
  }) {
    final result = create();
    if (block != null) result.block = block;
    if (error != null) result.error = error;
    return result;
  }

  GetBlockByTransactionIDResponseMessage._();

  factory GetBlockByTransactionIDResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockByTransactionIDResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockByTransactionIDResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcBlock>(1, _omitFieldNames ? '' : 'block',
        subBuilder: RpcBlock.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockByTransactionIDResponseMessage clone() =>
      GetBlockByTransactionIDResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockByTransactionIDResponseMessage copyWith(
          void Function(GetBlockByTransactionIDResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetBlockByTransactionIDResponseMessage))
          as GetBlockByTransactionIDResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockByTransactionIDResponseMessage create() =>
      GetBlockByTransactionIDResponseMessage._();
  @$core.override
  GetBlockByTransactionIDResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockByTransactionIDResponseMessage> createRepeated() =>
      $pb.PbList<GetBlockByTransactionIDResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockByTransactionIDResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetBlockByTransactionIDResponseMessage>(create);
  static GetBlockByTransactionIDResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  RpcBlock get block => $_getN(0);
  @$pb.TagNumber(1)
  set block(RpcBlock value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBlock() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlock() => $_clearField(1);
  @$pb.TagNumber(1)
  RpcBlock ensureBlock() => $_ensure(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

class GetTransactionStatusRequestMessage extends $pb.GeneratedMessage {
  factory GetTransactionStatusRequestMessage({
    $core.String? transactionId,
  }) {
    final result = create();
    if (transactionId != null) result.transactionId = transactionId;
    return result;
  }

  GetTransactionStatusRequestMessage._();

  factory GetTransactionStatusRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTransactionStatusRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTransactionStatusRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'transactionId', protoName: 'transactionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionStatusRequestMessage clone() =>
      GetTransactionStatusRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionStatusRequestMessage copyWith(
          void Function(GetTransactionStatusRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetTransactionStatusRequestMessage))
          as GetTransactionStatusRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTransactionStatusRequestMessage create() =>
      GetTransactionStatusRequestMessage._();
  @$core.override
  GetTransactionStatusRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetTransactionStatusRequestMessage> createRepeated() =>
      $pb.PbList<GetTransactionStatusRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetTransactionStatusRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTransactionStatusRequestMessage>(
          create);
  static GetTransactionStatusRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get transactionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set transactionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTransactionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransactionId() => $_clearField(1);
}

class GetTransactionStatusResponseMessage extends $pb.GeneratedMessage {
  factory GetTransactionStatusResponseMessage({
    TransactionStatus? status,
    $fixnum.Int64? confirmations,
    $core.String? acceptingBlockHash,
    RPCError? error,
  }) {
    final result = create();
    if (status != null) result.status = status;
    if (confirmations != null) result.confirmations = confirmations;
    if (acceptingBlockHash != null)
      result.acceptingBlockHash = acceptingBlockHash;
    if (error != null) result.error = error;
    return result;
  }

  GetTransactionStatusResponseMessage._();

  factory GetTransactionStatusResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTransactionStatusResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTransactionStatusResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..e<TransactionStatus>(
        1, _omitFieldNames ? '' : 'status', $pb.PbFieldType.OE,
        defaultOrMaker: TransactionStatus.TRANSACTION_STATUS_UNKNOWN,
        valueOf: TransactionStatus.valueOf,
        enumValues: TransactionStatus.values)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'confirmations', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'acceptingBlockHash',
        protoName: 'acceptingBlockHash')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionStatusResponseMessage clone() =>
      GetTransactionStatusResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionStatusResponseMessage copyWith(
          void Function(GetTransactionStatusResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetTransactionStatusResponseMessage))
          as GetTransactionStatusResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTransactionStatusResponseMessage create() =>
      GetTransactionStatusResponseMessage._();
  @$core.override
  GetTransactionStatusResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetTransactionStatusResponseMessage> createRepeated() =>
      $pb.PbList<GetTransactionStatusResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetTransactionStatusResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetTransactionStatusResponseMessage>(create);
  static GetTransactionStatusResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  TransactionStatus get status => $_getN(0);
  @$pb.TagNumber(1)
  set status(TransactionStatus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get confirmations => $_getI64(1);
  @$pb.TagNumber(2)
  set confirmations($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasConfirmations() => $_has(1);
  @$pb.TagNumber(2)
  void clearConfirmations() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get acceptingBlockHash => $_getSZ(2);
  @$pb.TagNumber(3)
  set acceptingBlockHash($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAcceptingBlockHash() => $_has(2);
  @$pb.TagNumber(3)
  void clearAcceptingBlockHash() => $_clearField(3);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(3);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(3);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(3);
}

/// GetSubnetworkRequestMessage requests information about a specific subnetwork
///
/// Currently unimplemented
class GetSubnetworkRequestMessage extends $pb.GeneratedMessage {
  factory GetSubnetworkRequestMessage({
    $core.String? subnetworkId,
  }) {
    final result = create();
    if (subnetworkId != null) result.subnetworkId = subnetworkId;
    return result;
  }

  GetSubnetworkRequestMessage._();

  factory GetSubnetworkRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetSubnetworkRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSubnetworkRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'subnetworkId', protoName: 'subnetworkId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSubnetworkRequestMessage clone() =>
      GetSubnetworkRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSubnetworkRequestMessage copyWith(
          void Function(GetSubnetworkRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetSubnetworkRequestMessage))
          as GetSubnetworkRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetSubnetworkRequestMessage create() =>
      GetSubnetworkRequestMessage._();
  @$core.override
  GetSubnetworkRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetSubnetworkRequestMessage> createRepeated() =>
      $pb.PbList<GetSubnetworkRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetSubnetworkRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSubnetworkRequestMessage>(create);
  static GetSubnetworkRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get subnetworkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set subnetworkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSubnetworkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSubnetworkId() => $_clearField(1);
}

class GetSubnetworkResponseMessage extends $pb.GeneratedMessage {
  factory GetSubnetworkResponseMessage({
    $fixnum.Int64? gasLimit,
    RPCError? error,
  }) {
    final result = create();
    if (gasLimit != null) result.gasLimit = gasLimit;
    if (error != null) result.error = error;
    return result;
  }

  GetSubnetworkResponseMessage._();

  factory GetSubnetworkResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetSubnetworkResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSubnetworkResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'gasLimit', $pb.PbFieldType.OU6,
        protoName: 'gasLimit', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSubnetworkResponseMessage clone() =>
      GetSubnetworkResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSubnetworkResponseMessage copyWith(
          void Function(GetSubnetworkResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetSubnetworkResponseMessage))
          as GetSubnetworkResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetSubnetworkResponseMessage create() =>
      GetSubnetworkResponseMessage._();
  @$core.override
  GetSubnetworkResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetSubnetworkResponseMessage> createRepeated() =>
      $pb.PbList<GetSubnetworkResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetSubnetworkResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSubnetworkResponseMessage>(create);
  static GetSubnetworkResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get gasLimit => $_getI64(0);
  @$pb.TagNumber(1)
  set gasLimit($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGasLimit() => $_has(0);
  @$pb.TagNumber(1)
  void clearGasLimit() => $_clearField(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetVirtualSelectedParentChainFromBlockRequestMessage requests the virtual selected
/// parent chain from some startHash to this qdag's current virtual
class GetVirtualSelectedParentChainFromBlockRequestMessage
    extends $pb.GeneratedMessage {
  factory GetVirtualSelectedParentChainFromBlockRequestMessage({
    $core.String? startHash,
    $core.bool? includeAcceptedTransactionIds,
  }) {
    final result = create();
    if (startHash != null) result.startHash = startHash;
    if (includeAcceptedTransactionIds != null)
      result.includeAcceptedTransactionIds = includeAcceptedTransactionIds;
    return result;
  }

  GetVirtualSelectedParentChainFromBlockRequestMessage._();

  factory GetVirtualSelectedParentChainFromBlockRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetVirtualSelectedParentChainFromBlockRequestMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'GetVirtualSelectedParentChainFromBlockRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'startHash', protoName: 'startHash')
    ..aOB(2, _omitFieldNames ? '' : 'includeAcceptedTransactionIds',
        protoName: 'includeAcceptedTransactionIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVirtualSelectedParentChainFromBlockRequestMessage clone() =>
      GetVirtualSelectedParentChainFromBlockRequestMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVirtualSelectedParentChainFromBlockRequestMessage copyWith(
          void Function(GetVirtualSelectedParentChainFromBlockRequestMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as GetVirtualSelectedParentChainFromBlockRequestMessage))
          as GetVirtualSelectedParentChainFromBlockRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetVirtualSelectedParentChainFromBlockRequestMessage create() =>
      GetVirtualSelectedParentChainFromBlockRequestMessage._();
  @$core.override
  GetVirtualSelectedParentChainFromBlockRequestMessage createEmptyInstance() =>
      create();
  static $pb.PbList<GetVirtualSelectedParentChainFromBlockRequestMessage>
      createRepeated() =>
          $pb.PbList<GetVirtualSelectedParentChainFromBlockRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetVirtualSelectedParentChainFromBlockRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetVirtualSelectedParentChainFromBlockRequestMessage>(create);
  static GetVirtualSelectedParentChainFromBlockRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get startHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set startHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStartHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartHash() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeAcceptedTransactionIds => $_getBF(1);
  @$pb.TagNumber(2)
  set includeAcceptedTransactionIds($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeAcceptedTransactionIds() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeAcceptedTransactionIds() => $_clearField(2);
}

class AcceptedTransactionIds extends $pb.GeneratedMessage {
  factory AcceptedTransactionIds({
    $core.String? acceptingBlockHash,
    $core.Iterable<$core.String>? acceptedTransactionIds,
  }) {
    final result = create();
    if (acceptingBlockHash != null)
      result.acceptingBlockHash = acceptingBlockHash;
    if (acceptedTransactionIds != null)
      result.acceptedTransactionIds.addAll(acceptedTransactionIds);
    return result;
  }

  AcceptedTransactionIds._();

  factory AcceptedTransactionIds.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AcceptedTransactionIds.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AcceptedTransactionIds',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'acceptingBlockHash',
        protoName: 'acceptingBlockHash')
    ..pPS(2, _omitFieldNames ? '' : 'acceptedTransactionIds',
        protoName: 'acceptedTransactionIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AcceptedTransactionIds clone() =>
      AcceptedTransactionIds()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AcceptedTransactionIds copyWith(
          void Function(AcceptedTransactionIds) updates) =>
      super.copyWith((message) => updates(message as AcceptedTransactionIds))
          as AcceptedTransactionIds;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AcceptedTransactionIds create() => AcceptedTransactionIds._();
  @$core.override
  AcceptedTransactionIds createEmptyInstance() => create();
  static $pb.PbList<AcceptedTransactionIds> createRepeated() =>
      $pb.PbList<AcceptedTransactionIds>();
  @$core.pragma('dart2js:noInline')
  static AcceptedTransactionIds getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AcceptedTransactionIds>(create);
  static AcceptedTransactionIds? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get acceptingBlockHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set acceptingBlockHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAcceptingBlockHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearAcceptingBlockHash() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get acceptedTransactionIds => $_getList(1);
}

class GetVirtualSelectedParentChainFromBlockResponseMessage
    extends $pb.GeneratedMessage {
  factory GetVirtualSelectedParentChainFromBlockResponseMessage({
    $core.Iterable<$core.String>? removedChainBlockHashes,
    $core.Iterable<AcceptedTransactionIds>? acceptedTransactionIds,
    $core.Iterable<$core.String>? addedChainBlockHashes,
    RPCError? error,
  }) {
    final result = create();
    if (removedChainBlockHashes != null)
      result.removedChainBlockHashes.addAll(removedChainBlockHashes);
    if (acceptedTransactionIds != null)
      result.acceptedTransactionIds.addAll(acceptedTransactionIds);
    if (addedChainBlockHashes != null)
      result.addedChainBlockHashes.addAll(addedChainBlockHashes);
    if (error != null) result.error = error;
    return result;
  }

  GetVirtualSelectedParentChainFromBlockResponseMessage._();

  factory GetVirtualSelectedParentChainFromBlockResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetVirtualSelectedParentChainFromBlockResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'GetVirtualSelectedParentChainFromBlockResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'removedChainBlockHashes',
        protoName: 'removedChainBlockHashes')
    ..pc<AcceptedTransactionIds>(
        2, _omitFieldNames ? '' : 'acceptedTransactionIds', $pb.PbFieldType.PM,
        protoName: 'acceptedTransactionIds',
        subBuilder: AcceptedTransactionIds.create)
    ..pPS(3, _omitFieldNames ? '' : 'addedChainBlockHashes',
        protoName: 'addedChainBlockHashes')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVirtualSelectedParentChainFromBlockResponseMessage clone() =>
      GetVirtualSelectedParentChainFromBlockResponseMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVirtualSelectedParentChainFromBlockResponseMessage copyWith(
          void Function(GetVirtualSelectedParentChainFromBlockResponseMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as GetVirtualSelectedParentChainFromBlockResponseMessage))
          as GetVirtualSelectedParentChainFromBlockResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetVirtualSelectedParentChainFromBlockResponseMessage create() =>
      GetVirtualSelectedParentChainFromBlockResponseMessage._();
  @$core.override
  GetVirtualSelectedParentChainFromBlockResponseMessage createEmptyInstance() =>
      create();
  static $pb.PbList<GetVirtualSelectedParentChainFromBlockResponseMessage>
      createRepeated() =>
          $pb.PbList<GetVirtualSelectedParentChainFromBlockResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetVirtualSelectedParentChainFromBlockResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetVirtualSelectedParentChainFromBlockResponseMessage>(create);
  static GetVirtualSelectedParentChainFromBlockResponseMessage?
      _defaultInstance;

  /// The chain blocks that were removed, in high-to-low order
  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get removedChainBlockHashes => $_getList(0);

  /// The transactions accepted by each block in addedChainBlockHashes.
  /// Will be filled only if `includeAcceptedTransactionIds = true` in the request.
  @$pb.TagNumber(2)
  $pb.PbList<AcceptedTransactionIds> get acceptedTransactionIds => $_getList(1);

  /// The chain blocks that were added, in low-to-high order
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get addedChainBlockHashes => $_getList(2);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(3);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(3);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(3);
}

/// GetBlocksRequestMessage requests blocks between a certain block lowHash up to this
/// qdag's current virtual.
class GetBlocksRequestMessage extends $pb.GeneratedMessage {
  factory GetBlocksRequestMessage({
    $core.String? lowHash,
    $core.bool? includeBlocks,
    $core.bool? includeTransactions,
  }) {
    final result = create();
    if (lowHash != null) result.lowHash = lowHash;
    if (includeBlocks != null) result.includeBlocks = includeBlocks;
    if (includeTransactions != null)
      result.includeTransactions = includeTransactions;
    return result;
  }

  GetBlocksRequestMessage._();

  factory GetBlocksRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlocksRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlocksRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'lowHash', protoName: 'lowHash')
    ..aOB(2, _omitFieldNames ? '' : 'includeBlocks', protoName: 'includeBlocks')
    ..aOB(3, _omitFieldNames ? '' : 'includeTransactions',
        protoName: 'includeTransactions')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlocksRequestMessage clone() =>
      GetBlocksRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlocksRequestMessage copyWith(
          void Function(GetBlocksRequestMessage) updates) =>
      super.copyWith((message) => updates(message as GetBlocksRequestMessage))
          as GetBlocksRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlocksRequestMessage create() => GetBlocksRequestMessage._();
  @$core.override
  GetBlocksRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlocksRequestMessage> createRepeated() =>
      $pb.PbList<GetBlocksRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlocksRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlocksRequestMessage>(create);
  static GetBlocksRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get lowHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set lowHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLowHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearLowHash() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeBlocks => $_getBF(1);
  @$pb.TagNumber(2)
  set includeBlocks($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeBlocks() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeBlocks() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get includeTransactions => $_getBF(2);
  @$pb.TagNumber(3)
  set includeTransactions($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludeTransactions() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncludeTransactions() => $_clearField(3);
}

class GetBlocksResponseMessage extends $pb.GeneratedMessage {
  factory GetBlocksResponseMessage({
    $core.Iterable<RpcBlock>? blocks,
    $core.Iterable<$core.String>? blockHashes,
    RPCError? error,
  }) {
    final result = create();
    if (blocks != null) result.blocks.addAll(blocks);
    if (blockHashes != null) result.blockHashes.addAll(blockHashes);
    if (error != null) result.error = error;
    return result;
  }

  GetBlocksResponseMessage._();

  factory GetBlocksResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlocksResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlocksResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<RpcBlock>(3, _omitFieldNames ? '' : 'blocks', $pb.PbFieldType.PM,
        subBuilder: RpcBlock.create)
    ..pPS(4, _omitFieldNames ? '' : 'blockHashes', protoName: 'blockHashes')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlocksResponseMessage clone() =>
      GetBlocksResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlocksResponseMessage copyWith(
          void Function(GetBlocksResponseMessage) updates) =>
      super.copyWith((message) => updates(message as GetBlocksResponseMessage))
          as GetBlocksResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlocksResponseMessage create() => GetBlocksResponseMessage._();
  @$core.override
  GetBlocksResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlocksResponseMessage> createRepeated() =>
      $pb.PbList<GetBlocksResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlocksResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlocksResponseMessage>(create);
  static GetBlocksResponseMessage? _defaultInstance;

  @$pb.TagNumber(3)
  $pb.PbList<RpcBlock> get blocks => $_getList(0);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get blockHashes => $_getList(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(2);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(2);
}

/// GetBlockCountRequestMessage requests the current number of blocks in this qdag.
/// Note that this number may decrease as pruning occurs.
class GetBlockCountRequestMessage extends $pb.GeneratedMessage {
  factory GetBlockCountRequestMessage() => create();

  GetBlockCountRequestMessage._();

  factory GetBlockCountRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockCountRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockCountRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockCountRequestMessage clone() =>
      GetBlockCountRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockCountRequestMessage copyWith(
          void Function(GetBlockCountRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetBlockCountRequestMessage))
          as GetBlockCountRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockCountRequestMessage create() =>
      GetBlockCountRequestMessage._();
  @$core.override
  GetBlockCountRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockCountRequestMessage> createRepeated() =>
      $pb.PbList<GetBlockCountRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockCountRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockCountRequestMessage>(create);
  static GetBlockCountRequestMessage? _defaultInstance;
}

class GetBlockCountResponseMessage extends $pb.GeneratedMessage {
  factory GetBlockCountResponseMessage({
    $fixnum.Int64? blockCount,
    $fixnum.Int64? headerCount,
    RPCError? error,
  }) {
    final result = create();
    if (blockCount != null) result.blockCount = blockCount;
    if (headerCount != null) result.headerCount = headerCount;
    if (error != null) result.error = error;
    return result;
  }

  GetBlockCountResponseMessage._();

  factory GetBlockCountResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockCountResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockCountResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'blockCount', $pb.PbFieldType.OU6,
        protoName: 'blockCount', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'headerCount', $pb.PbFieldType.OU6,
        protoName: 'headerCount', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockCountResponseMessage clone() =>
      GetBlockCountResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockCountResponseMessage copyWith(
          void Function(GetBlockCountResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetBlockCountResponseMessage))
          as GetBlockCountResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockCountResponseMessage create() =>
      GetBlockCountResponseMessage._();
  @$core.override
  GetBlockCountResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockCountResponseMessage> createRepeated() =>
      $pb.PbList<GetBlockCountResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockCountResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockCountResponseMessage>(create);
  static GetBlockCountResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get blockCount => $_getI64(0);
  @$pb.TagNumber(1)
  set blockCount($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBlockCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlockCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get headerCount => $_getI64(1);
  @$pb.TagNumber(2)
  set headerCount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHeaderCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeaderCount() => $_clearField(2);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(2);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(2);
}

/// GetBlockDagInfoRequestMessage requests general information about the current state
/// of this qdag's DAG.
class GetBlockDagInfoRequestMessage extends $pb.GeneratedMessage {
  factory GetBlockDagInfoRequestMessage() => create();

  GetBlockDagInfoRequestMessage._();

  factory GetBlockDagInfoRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockDagInfoRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockDagInfoRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockDagInfoRequestMessage clone() =>
      GetBlockDagInfoRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockDagInfoRequestMessage copyWith(
          void Function(GetBlockDagInfoRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetBlockDagInfoRequestMessage))
          as GetBlockDagInfoRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockDagInfoRequestMessage create() =>
      GetBlockDagInfoRequestMessage._();
  @$core.override
  GetBlockDagInfoRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockDagInfoRequestMessage> createRepeated() =>
      $pb.PbList<GetBlockDagInfoRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockDagInfoRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockDagInfoRequestMessage>(create);
  static GetBlockDagInfoRequestMessage? _defaultInstance;
}

class GetBlockDagInfoResponseMessage extends $pb.GeneratedMessage {
  factory GetBlockDagInfoResponseMessage({
    $core.String? networkName,
    $fixnum.Int64? blockCount,
    $fixnum.Int64? headerCount,
    $core.Iterable<$core.String>? tipHashes,
    $core.double? difficulty,
    $fixnum.Int64? pastMedianTime,
    $core.Iterable<$core.String>? virtualParentHashes,
    $core.String? pruningPointHash,
    $fixnum.Int64? virtualDaaScore,
    RPCError? error,
  }) {
    final result = create();
    if (networkName != null) result.networkName = networkName;
    if (blockCount != null) result.blockCount = blockCount;
    if (headerCount != null) result.headerCount = headerCount;
    if (tipHashes != null) result.tipHashes.addAll(tipHashes);
    if (difficulty != null) result.difficulty = difficulty;
    if (pastMedianTime != null) result.pastMedianTime = pastMedianTime;
    if (virtualParentHashes != null)
      result.virtualParentHashes.addAll(virtualParentHashes);
    if (pruningPointHash != null) result.pruningPointHash = pruningPointHash;
    if (virtualDaaScore != null) result.virtualDaaScore = virtualDaaScore;
    if (error != null) result.error = error;
    return result;
  }

  GetBlockDagInfoResponseMessage._();

  factory GetBlockDagInfoResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockDagInfoResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockDagInfoResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'networkName', protoName: 'networkName')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'blockCount', $pb.PbFieldType.OU6,
        protoName: 'blockCount', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'headerCount', $pb.PbFieldType.OU6,
        protoName: 'headerCount', defaultOrMaker: $fixnum.Int64.ZERO)
    ..pPS(4, _omitFieldNames ? '' : 'tipHashes', protoName: 'tipHashes')
    ..a<$core.double>(
        5, _omitFieldNames ? '' : 'difficulty', $pb.PbFieldType.OD)
    ..aInt64(6, _omitFieldNames ? '' : 'pastMedianTime',
        protoName: 'pastMedianTime')
    ..pPS(7, _omitFieldNames ? '' : 'virtualParentHashes',
        protoName: 'virtualParentHashes')
    ..aOS(8, _omitFieldNames ? '' : 'pruningPointHash',
        protoName: 'pruningPointHash')
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'virtualDaaScore', $pb.PbFieldType.OU6,
        protoName: 'virtualDaaScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockDagInfoResponseMessage clone() =>
      GetBlockDagInfoResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockDagInfoResponseMessage copyWith(
          void Function(GetBlockDagInfoResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetBlockDagInfoResponseMessage))
          as GetBlockDagInfoResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockDagInfoResponseMessage create() =>
      GetBlockDagInfoResponseMessage._();
  @$core.override
  GetBlockDagInfoResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockDagInfoResponseMessage> createRepeated() =>
      $pb.PbList<GetBlockDagInfoResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockDagInfoResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockDagInfoResponseMessage>(create);
  static GetBlockDagInfoResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get networkName => $_getSZ(0);
  @$pb.TagNumber(1)
  set networkName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNetworkName() => $_has(0);
  @$pb.TagNumber(1)
  void clearNetworkName() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get blockCount => $_getI64(1);
  @$pb.TagNumber(2)
  set blockCount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBlockCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearBlockCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get headerCount => $_getI64(2);
  @$pb.TagNumber(3)
  set headerCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHeaderCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearHeaderCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get tipHashes => $_getList(3);

  @$pb.TagNumber(5)
  $core.double get difficulty => $_getN(4);
  @$pb.TagNumber(5)
  set difficulty($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDifficulty() => $_has(4);
  @$pb.TagNumber(5)
  void clearDifficulty() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get pastMedianTime => $_getI64(5);
  @$pb.TagNumber(6)
  set pastMedianTime($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPastMedianTime() => $_has(5);
  @$pb.TagNumber(6)
  void clearPastMedianTime() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get virtualParentHashes => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get pruningPointHash => $_getSZ(7);
  @$pb.TagNumber(8)
  set pruningPointHash($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPruningPointHash() => $_has(7);
  @$pb.TagNumber(8)
  void clearPruningPointHash() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get virtualDaaScore => $_getI64(8);
  @$pb.TagNumber(9)
  set virtualDaaScore($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasVirtualDaaScore() => $_has(8);
  @$pb.TagNumber(9)
  void clearVirtualDaaScore() => $_clearField(9);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(9);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(9);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(9);
}

class ResolveFinalityConflictRequestMessage extends $pb.GeneratedMessage {
  factory ResolveFinalityConflictRequestMessage({
    $core.String? finalityBlockHash,
  }) {
    final result = create();
    if (finalityBlockHash != null) result.finalityBlockHash = finalityBlockHash;
    return result;
  }

  ResolveFinalityConflictRequestMessage._();

  factory ResolveFinalityConflictRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ResolveFinalityConflictRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveFinalityConflictRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'finalityBlockHash',
        protoName: 'finalityBlockHash')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveFinalityConflictRequestMessage clone() =>
      ResolveFinalityConflictRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveFinalityConflictRequestMessage copyWith(
          void Function(ResolveFinalityConflictRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as ResolveFinalityConflictRequestMessage))
          as ResolveFinalityConflictRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResolveFinalityConflictRequestMessage create() =>
      ResolveFinalityConflictRequestMessage._();
  @$core.override
  ResolveFinalityConflictRequestMessage createEmptyInstance() => create();
  static $pb.PbList<ResolveFinalityConflictRequestMessage> createRepeated() =>
      $pb.PbList<ResolveFinalityConflictRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static ResolveFinalityConflictRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          ResolveFinalityConflictRequestMessage>(create);
  static ResolveFinalityConflictRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get finalityBlockHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set finalityBlockHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFinalityBlockHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearFinalityBlockHash() => $_clearField(1);
}

class ResolveFinalityConflictResponseMessage extends $pb.GeneratedMessage {
  factory ResolveFinalityConflictResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  ResolveFinalityConflictResponseMessage._();

  factory ResolveFinalityConflictResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ResolveFinalityConflictResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveFinalityConflictResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveFinalityConflictResponseMessage clone() =>
      ResolveFinalityConflictResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveFinalityConflictResponseMessage copyWith(
          void Function(ResolveFinalityConflictResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as ResolveFinalityConflictResponseMessage))
          as ResolveFinalityConflictResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResolveFinalityConflictResponseMessage create() =>
      ResolveFinalityConflictResponseMessage._();
  @$core.override
  ResolveFinalityConflictResponseMessage createEmptyInstance() => create();
  static $pb.PbList<ResolveFinalityConflictResponseMessage> createRepeated() =>
      $pb.PbList<ResolveFinalityConflictResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static ResolveFinalityConflictResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          ResolveFinalityConflictResponseMessage>(create);
  static ResolveFinalityConflictResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

class NotifyFinalityConflictsRequestMessage extends $pb.GeneratedMessage {
  factory NotifyFinalityConflictsRequestMessage() => create();

  NotifyFinalityConflictsRequestMessage._();

  factory NotifyFinalityConflictsRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyFinalityConflictsRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyFinalityConflictsRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyFinalityConflictsRequestMessage clone() =>
      NotifyFinalityConflictsRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyFinalityConflictsRequestMessage copyWith(
          void Function(NotifyFinalityConflictsRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NotifyFinalityConflictsRequestMessage))
          as NotifyFinalityConflictsRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyFinalityConflictsRequestMessage create() =>
      NotifyFinalityConflictsRequestMessage._();
  @$core.override
  NotifyFinalityConflictsRequestMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyFinalityConflictsRequestMessage> createRepeated() =>
      $pb.PbList<NotifyFinalityConflictsRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyFinalityConflictsRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyFinalityConflictsRequestMessage>(create);
  static NotifyFinalityConflictsRequestMessage? _defaultInstance;
}

class NotifyFinalityConflictsResponseMessage extends $pb.GeneratedMessage {
  factory NotifyFinalityConflictsResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  NotifyFinalityConflictsResponseMessage._();

  factory NotifyFinalityConflictsResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyFinalityConflictsResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyFinalityConflictsResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyFinalityConflictsResponseMessage clone() =>
      NotifyFinalityConflictsResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyFinalityConflictsResponseMessage copyWith(
          void Function(NotifyFinalityConflictsResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NotifyFinalityConflictsResponseMessage))
          as NotifyFinalityConflictsResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyFinalityConflictsResponseMessage create() =>
      NotifyFinalityConflictsResponseMessage._();
  @$core.override
  NotifyFinalityConflictsResponseMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyFinalityConflictsResponseMessage> createRepeated() =>
      $pb.PbList<NotifyFinalityConflictsResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyFinalityConflictsResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyFinalityConflictsResponseMessage>(create);
  static NotifyFinalityConflictsResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

class FinalityConflictNotificationMessage extends $pb.GeneratedMessage {
  factory FinalityConflictNotificationMessage({
    $core.String? violatingBlockHash,
  }) {
    final result = create();
    if (violatingBlockHash != null)
      result.violatingBlockHash = violatingBlockHash;
    return result;
  }

  FinalityConflictNotificationMessage._();

  factory FinalityConflictNotificationMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FinalityConflictNotificationMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FinalityConflictNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'violatingBlockHash',
        protoName: 'violatingBlockHash')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinalityConflictNotificationMessage clone() =>
      FinalityConflictNotificationMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinalityConflictNotificationMessage copyWith(
          void Function(FinalityConflictNotificationMessage) updates) =>
      super.copyWith((message) =>
              updates(message as FinalityConflictNotificationMessage))
          as FinalityConflictNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FinalityConflictNotificationMessage create() =>
      FinalityConflictNotificationMessage._();
  @$core.override
  FinalityConflictNotificationMessage createEmptyInstance() => create();
  static $pb.PbList<FinalityConflictNotificationMessage> createRepeated() =>
      $pb.PbList<FinalityConflictNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static FinalityConflictNotificationMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          FinalityConflictNotificationMessage>(create);
  static FinalityConflictNotificationMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get violatingBlockHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set violatingBlockHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasViolatingBlockHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearViolatingBlockHash() => $_clearField(1);
}

class FinalityConflictResolvedNotificationMessage extends $pb.GeneratedMessage {
  factory FinalityConflictResolvedNotificationMessage({
    $core.String? finalityBlockHash,
  }) {
    final result = create();
    if (finalityBlockHash != null) result.finalityBlockHash = finalityBlockHash;
    return result;
  }

  FinalityConflictResolvedNotificationMessage._();

  factory FinalityConflictResolvedNotificationMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FinalityConflictResolvedNotificationMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FinalityConflictResolvedNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'finalityBlockHash',
        protoName: 'finalityBlockHash')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinalityConflictResolvedNotificationMessage clone() =>
      FinalityConflictResolvedNotificationMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FinalityConflictResolvedNotificationMessage copyWith(
          void Function(FinalityConflictResolvedNotificationMessage) updates) =>
      super.copyWith((message) =>
              updates(message as FinalityConflictResolvedNotificationMessage))
          as FinalityConflictResolvedNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FinalityConflictResolvedNotificationMessage create() =>
      FinalityConflictResolvedNotificationMessage._();
  @$core.override
  FinalityConflictResolvedNotificationMessage createEmptyInstance() => create();
  static $pb.PbList<FinalityConflictResolvedNotificationMessage>
      createRepeated() =>
          $pb.PbList<FinalityConflictResolvedNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static FinalityConflictResolvedNotificationMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          FinalityConflictResolvedNotificationMessage>(create);
  static FinalityConflictResolvedNotificationMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get finalityBlockHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set finalityBlockHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFinalityBlockHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearFinalityBlockHash() => $_clearField(1);
}

/// ShutDownRequestMessage shuts down this qdag.
class ShutDownRequestMessage extends $pb.GeneratedMessage {
  factory ShutDownRequestMessage() => create();

  ShutDownRequestMessage._();

  factory ShutDownRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ShutDownRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShutDownRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShutDownRequestMessage clone() =>
      ShutDownRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShutDownRequestMessage copyWith(
          void Function(ShutDownRequestMessage) updates) =>
      super.copyWith((message) => updates(message as ShutDownRequestMessage))
          as ShutDownRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ShutDownRequestMessage create() => ShutDownRequestMessage._();
  @$core.override
  ShutDownRequestMessage createEmptyInstance() => create();
  static $pb.PbList<ShutDownRequestMessage> createRepeated() =>
      $pb.PbList<ShutDownRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static ShutDownRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ShutDownRequestMessage>(create);
  static ShutDownRequestMessage? _defaultInstance;
}

class ShutDownResponseMessage extends $pb.GeneratedMessage {
  factory ShutDownResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  ShutDownResponseMessage._();

  factory ShutDownResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ShutDownResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShutDownResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShutDownResponseMessage clone() =>
      ShutDownResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShutDownResponseMessage copyWith(
          void Function(ShutDownResponseMessage) updates) =>
      super.copyWith((message) => updates(message as ShutDownResponseMessage))
          as ShutDownResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ShutDownResponseMessage create() => ShutDownResponseMessage._();
  @$core.override
  ShutDownResponseMessage createEmptyInstance() => create();
  static $pb.PbList<ShutDownResponseMessage> createRepeated() =>
      $pb.PbList<ShutDownResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static ShutDownResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ShutDownResponseMessage>(create);
  static ShutDownResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// GetHeadersRequestMessage requests headers between the given startHash and the
/// current virtual, up to the given limit.
class GetHeadersRequestMessage extends $pb.GeneratedMessage {
  factory GetHeadersRequestMessage({
    $core.String? startHash,
    $fixnum.Int64? limit,
    $core.bool? isAscending,
  }) {
    final result = create();
    if (startHash != null) result.startHash = startHash;
    if (limit != null) result.limit = limit;
    if (isAscending != null) result.isAscending = isAscending;
    return result;
  }

  GetHeadersRequestMessage._();

  factory GetHeadersRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetHeadersRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHeadersRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'startHash', protoName: 'startHash')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'isAscending', protoName: 'isAscending')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeadersRequestMessage clone() =>
      GetHeadersRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeadersRequestMessage copyWith(
          void Function(GetHeadersRequestMessage) updates) =>
      super.copyWith((message) => updates(message as GetHeadersRequestMessage))
          as GetHeadersRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetHeadersRequestMessage create() => GetHeadersRequestMessage._();
  @$core.override
  GetHeadersRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetHeadersRequestMessage> createRepeated() =>
      $pb.PbList<GetHeadersRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetHeadersRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHeadersRequestMessage>(create);
  static GetHeadersRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get startHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set startHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStartHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartHash() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get limit => $_getI64(1);
  @$pb.TagNumber(2)
  set limit($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isAscending => $_getBF(2);
  @$pb.TagNumber(3)
  set isAscending($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsAscending() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsAscending() => $_clearField(3);
}

class GetHeadersResponseMessage extends $pb.GeneratedMessage {
  factory GetHeadersResponseMessage({
    $core.Iterable<$core.String>? headers,
    RPCError? error,
  }) {
    final result = create();
    if (headers != null) result.headers.addAll(headers);
    if (error != null) result.error = error;
    return result;
  }

  GetHeadersResponseMessage._();

  factory GetHeadersResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetHeadersResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHeadersResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'headers')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeadersResponseMessage clone() =>
      GetHeadersResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeadersResponseMessage copyWith(
          void Function(GetHeadersResponseMessage) updates) =>
      super.copyWith((message) => updates(message as GetHeadersResponseMessage))
          as GetHeadersResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetHeadersResponseMessage create() => GetHeadersResponseMessage._();
  @$core.override
  GetHeadersResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetHeadersResponseMessage> createRepeated() =>
      $pb.PbList<GetHeadersResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetHeadersResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHeadersResponseMessage>(create);
  static GetHeadersResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get headers => $_getList(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// NotifyUtxosChangedRequestMessage registers this connection for utxoChanged notifications
/// for the given addresses.
///
/// This call is only available when this qdag was started with `--utxoindex`
///
/// See: UtxosChangedNotificationMessage
class NotifyUtxosChangedRequestMessage extends $pb.GeneratedMessage {
  factory NotifyUtxosChangedRequestMessage({
    $core.Iterable<$core.String>? addresses,
  }) {
    final result = create();
    if (addresses != null) result.addresses.addAll(addresses);
    return result;
  }

  NotifyUtxosChangedRequestMessage._();

  factory NotifyUtxosChangedRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyUtxosChangedRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyUtxosChangedRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'addresses')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyUtxosChangedRequestMessage clone() =>
      NotifyUtxosChangedRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyUtxosChangedRequestMessage copyWith(
          void Function(NotifyUtxosChangedRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as NotifyUtxosChangedRequestMessage))
          as NotifyUtxosChangedRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyUtxosChangedRequestMessage create() =>
      NotifyUtxosChangedRequestMessage._();
  @$core.override
  NotifyUtxosChangedRequestMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyUtxosChangedRequestMessage> createRepeated() =>
      $pb.PbList<NotifyUtxosChangedRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyUtxosChangedRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotifyUtxosChangedRequestMessage>(
          create);
  static NotifyUtxosChangedRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addresses => $_getList(0);
}

class NotifyUtxosChangedResponseMessage extends $pb.GeneratedMessage {
  factory NotifyUtxosChangedResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  NotifyUtxosChangedResponseMessage._();

  factory NotifyUtxosChangedResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyUtxosChangedResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyUtxosChangedResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyUtxosChangedResponseMessage clone() =>
      NotifyUtxosChangedResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyUtxosChangedResponseMessage copyWith(
          void Function(NotifyUtxosChangedResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NotifyUtxosChangedResponseMessage))
          as NotifyUtxosChangedResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyUtxosChangedResponseMessage create() =>
      NotifyUtxosChangedResponseMessage._();
  @$core.override
  NotifyUtxosChangedResponseMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyUtxosChangedResponseMessage> createRepeated() =>
      $pb.PbList<NotifyUtxosChangedResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyUtxosChangedResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotifyUtxosChangedResponseMessage>(
          create);
  static NotifyUtxosChangedResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// UtxosChangedNotificationMessage is sent whenever the UTXO index had been updated.
///
/// See: NotifyUtxosChangedRequestMessage
class UtxosChangedNotificationMessage extends $pb.GeneratedMessage {
  factory UtxosChangedNotificationMessage({
    $core.Iterable<UtxosByAddressesEntry>? added,
    $core.Iterable<UtxosByAddressesEntry>? removed,
  }) {
    final result = create();
    if (added != null) result.added.addAll(added);
    if (removed != null) result.removed.addAll(removed);
    return result;
  }

  UtxosChangedNotificationMessage._();

  factory UtxosChangedNotificationMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UtxosChangedNotificationMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UtxosChangedNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<UtxosByAddressesEntry>(
        1, _omitFieldNames ? '' : 'added', $pb.PbFieldType.PM,
        subBuilder: UtxosByAddressesEntry.create)
    ..pc<UtxosByAddressesEntry>(
        2, _omitFieldNames ? '' : 'removed', $pb.PbFieldType.PM,
        subBuilder: UtxosByAddressesEntry.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UtxosChangedNotificationMessage clone() =>
      UtxosChangedNotificationMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UtxosChangedNotificationMessage copyWith(
          void Function(UtxosChangedNotificationMessage) updates) =>
      super.copyWith(
              (message) => updates(message as UtxosChangedNotificationMessage))
          as UtxosChangedNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UtxosChangedNotificationMessage create() =>
      UtxosChangedNotificationMessage._();
  @$core.override
  UtxosChangedNotificationMessage createEmptyInstance() => create();
  static $pb.PbList<UtxosChangedNotificationMessage> createRepeated() =>
      $pb.PbList<UtxosChangedNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static UtxosChangedNotificationMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UtxosChangedNotificationMessage>(
          create);
  static UtxosChangedNotificationMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<UtxosByAddressesEntry> get added => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<UtxosByAddressesEntry> get removed => $_getList(1);
}

class UtxosByAddressesEntry extends $pb.GeneratedMessage {
  factory UtxosByAddressesEntry({
    $core.String? address,
    RpcOutpoint? outpoint,
    RpcUtxoEntry? utxoEntry,
  }) {
    final result = create();
    if (address != null) result.address = address;
    if (outpoint != null) result.outpoint = outpoint;
    if (utxoEntry != null) result.utxoEntry = utxoEntry;
    return result;
  }

  UtxosByAddressesEntry._();

  factory UtxosByAddressesEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UtxosByAddressesEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UtxosByAddressesEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'address')
    ..aOM<RpcOutpoint>(2, _omitFieldNames ? '' : 'outpoint',
        subBuilder: RpcOutpoint.create)
    ..aOM<RpcUtxoEntry>(3, _omitFieldNames ? '' : 'utxoEntry',
        protoName: 'utxoEntry', subBuilder: RpcUtxoEntry.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UtxosByAddressesEntry clone() =>
      UtxosByAddressesEntry()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UtxosByAddressesEntry copyWith(
          void Function(UtxosByAddressesEntry) updates) =>
      super.copyWith((message) => updates(message as UtxosByAddressesEntry))
          as UtxosByAddressesEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UtxosByAddressesEntry create() => UtxosByAddressesEntry._();
  @$core.override
  UtxosByAddressesEntry createEmptyInstance() => create();
  static $pb.PbList<UtxosByAddressesEntry> createRepeated() =>
      $pb.PbList<UtxosByAddressesEntry>();
  @$core.pragma('dart2js:noInline')
  static UtxosByAddressesEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UtxosByAddressesEntry>(create);
  static UtxosByAddressesEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get address => $_getSZ(0);
  @$pb.TagNumber(1)
  set address($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddress() => $_clearField(1);

  @$pb.TagNumber(2)
  RpcOutpoint get outpoint => $_getN(1);
  @$pb.TagNumber(2)
  set outpoint(RpcOutpoint value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOutpoint() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutpoint() => $_clearField(2);
  @$pb.TagNumber(2)
  RpcOutpoint ensureOutpoint() => $_ensure(1);

  @$pb.TagNumber(3)
  RpcUtxoEntry get utxoEntry => $_getN(2);
  @$pb.TagNumber(3)
  set utxoEntry(RpcUtxoEntry value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasUtxoEntry() => $_has(2);
  @$pb.TagNumber(3)
  void clearUtxoEntry() => $_clearField(3);
  @$pb.TagNumber(3)
  RpcUtxoEntry ensureUtxoEntry() => $_ensure(2);
}

/// StopNotifyingUtxosChangedRequestMessage unregisters this connection for utxoChanged notifications
/// for the given addresses.
///
/// This call is only available when this qdag was started with `--utxoindex`
///
/// See: UtxosChangedNotificationMessage
class StopNotifyingUtxosChangedRequestMessage extends $pb.GeneratedMessage {
  factory StopNotifyingUtxosChangedRequestMessage({
    $core.Iterable<$core.String>? addresses,
  }) {
    final result = create();
    if (addresses != null) result.addresses.addAll(addresses);
    return result;
  }

  StopNotifyingUtxosChangedRequestMessage._();

  factory StopNotifyingUtxosChangedRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory StopNotifyingUtxosChangedRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StopNotifyingUtxosChangedRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'addresses')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopNotifyingUtxosChangedRequestMessage clone() =>
      StopNotifyingUtxosChangedRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopNotifyingUtxosChangedRequestMessage copyWith(
          void Function(StopNotifyingUtxosChangedRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as StopNotifyingUtxosChangedRequestMessage))
          as StopNotifyingUtxosChangedRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StopNotifyingUtxosChangedRequestMessage create() =>
      StopNotifyingUtxosChangedRequestMessage._();
  @$core.override
  StopNotifyingUtxosChangedRequestMessage createEmptyInstance() => create();
  static $pb.PbList<StopNotifyingUtxosChangedRequestMessage> createRepeated() =>
      $pb.PbList<StopNotifyingUtxosChangedRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static StopNotifyingUtxosChangedRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          StopNotifyingUtxosChangedRequestMessage>(create);
  static StopNotifyingUtxosChangedRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addresses => $_getList(0);
}

class StopNotifyingUtxosChangedResponseMessage extends $pb.GeneratedMessage {
  factory StopNotifyingUtxosChangedResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  StopNotifyingUtxosChangedResponseMessage._();

  factory StopNotifyingUtxosChangedResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory StopNotifyingUtxosChangedResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StopNotifyingUtxosChangedResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopNotifyingUtxosChangedResponseMessage clone() =>
      StopNotifyingUtxosChangedResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopNotifyingUtxosChangedResponseMessage copyWith(
          void Function(StopNotifyingUtxosChangedResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as StopNotifyingUtxosChangedResponseMessage))
          as StopNotifyingUtxosChangedResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StopNotifyingUtxosChangedResponseMessage create() =>
      StopNotifyingUtxosChangedResponseMessage._();
  @$core.override
  StopNotifyingUtxosChangedResponseMessage createEmptyInstance() => create();
  static $pb.PbList<StopNotifyingUtxosChangedResponseMessage>
      createRepeated() =>
          $pb.PbList<StopNotifyingUtxosChangedResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static StopNotifyingUtxosChangedResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          StopNotifyingUtxosChangedResponseMessage>(create);
  static StopNotifyingUtxosChangedResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// GetUtxosByAddressesRequestMessage requests all current UTXOs for the given qdag addresses
///
/// This call is only available when this qdag was started with `--utxoindex`
class GetUtxosByAddressesRequestMessage extends $pb.GeneratedMessage {
  factory GetUtxosByAddressesRequestMessage({
    $core.Iterable<$core.String>? addresses,
    $core.int? limit,
  }) {
    final result = create();
    if (addresses != null) result.addresses.addAll(addresses);
    if (limit != null) result.limit = limit;
    return result;
  }

  GetUtxosByAddressesRequestMessage._();

  factory GetUtxosByAddressesRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetUtxosByAddressesRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUtxosByAddressesRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'addresses')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUtxosByAddressesRequestMessage clone() =>
      GetUtxosByAddressesRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUtxosByAddressesRequestMessage copyWith(
          void Function(GetUtxosByAddressesRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetUtxosByAddressesRequestMessage))
          as GetUtxosByAddressesRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetUtxosByAddressesRequestMessage create() =>
      GetUtxosByAddressesRequestMessage._();
  @$core.override
  GetUtxosByAddressesRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetUtxosByAddressesRequestMessage> createRepeated() =>
      $pb.PbList<GetUtxosByAddressesRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetUtxosByAddressesRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetUtxosByAddressesRequestMessage>(
          create);
  static GetUtxosByAddressesRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addresses => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get limit => $_getIZ(1);
  @$pb.TagNumber(2)
  set limit($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimit() => $_clearField(2);
}

class GetUtxosByAddressesResponseMessage extends $pb.GeneratedMessage {
  factory GetUtxosByAddressesResponseMessage({
    $core.Iterable<UtxosByAddressesEntry>? entries,
    RPCError? error,
  }) {
    final result = create();
    if (entries != null) result.entries.addAll(entries);
    if (error != null) result.error = error;
    return result;
  }

  GetUtxosByAddressesResponseMessage._();

  factory GetUtxosByAddressesResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetUtxosByAddressesResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUtxosByAddressesResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<UtxosByAddressesEntry>(
        1, _omitFieldNames ? '' : 'entries', $pb.PbFieldType.PM,
        subBuilder: UtxosByAddressesEntry.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUtxosByAddressesResponseMessage clone() =>
      GetUtxosByAddressesResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUtxosByAddressesResponseMessage copyWith(
          void Function(GetUtxosByAddressesResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetUtxosByAddressesResponseMessage))
          as GetUtxosByAddressesResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetUtxosByAddressesResponseMessage create() =>
      GetUtxosByAddressesResponseMessage._();
  @$core.override
  GetUtxosByAddressesResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetUtxosByAddressesResponseMessage> createRepeated() =>
      $pb.PbList<GetUtxosByAddressesResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetUtxosByAddressesResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetUtxosByAddressesResponseMessage>(
          create);
  static GetUtxosByAddressesResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<UtxosByAddressesEntry> get entries => $_getList(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetPaginatedUtxosByAddressesRequestMessage requests all current UTXOs for the given qdag addresses
///
/// This call is only available when this qdag was started with `--utxoindex`
class GetPaginatedUtxosByAddressesRequestMessage extends $pb.GeneratedMessage {
  factory GetPaginatedUtxosByAddressesRequestMessage({
    $core.Iterable<$core.String>? addresses,
    $core.int? offset,
    $core.int? limit,
  }) {
    final result = create();
    if (addresses != null) result.addresses.addAll(addresses);
    if (offset != null) result.offset = offset;
    if (limit != null) result.limit = limit;
    return result;
  }

  GetPaginatedUtxosByAddressesRequestMessage._();

  factory GetPaginatedUtxosByAddressesRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPaginatedUtxosByAddressesRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPaginatedUtxosByAddressesRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'addresses')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'offset', $pb.PbFieldType.OU3)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPaginatedUtxosByAddressesRequestMessage clone() =>
      GetPaginatedUtxosByAddressesRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPaginatedUtxosByAddressesRequestMessage copyWith(
          void Function(GetPaginatedUtxosByAddressesRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetPaginatedUtxosByAddressesRequestMessage))
          as GetPaginatedUtxosByAddressesRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPaginatedUtxosByAddressesRequestMessage create() =>
      GetPaginatedUtxosByAddressesRequestMessage._();
  @$core.override
  GetPaginatedUtxosByAddressesRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetPaginatedUtxosByAddressesRequestMessage>
      createRepeated() =>
          $pb.PbList<GetPaginatedUtxosByAddressesRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetPaginatedUtxosByAddressesRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetPaginatedUtxosByAddressesRequestMessage>(create);
  static GetPaginatedUtxosByAddressesRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addresses => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get offset => $_getIZ(1);
  @$pb.TagNumber(2)
  set offset($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get limit => $_getIZ(2);
  @$pb.TagNumber(3)
  set limit($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimit() => $_clearField(3);
}

class GetPaginatedUtxosByAddressesResponseMessage extends $pb.GeneratedMessage {
  factory GetPaginatedUtxosByAddressesResponseMessage({
    $core.Iterable<UtxosByAddressesEntry>? entries,
    RPCError? error,
  }) {
    final result = create();
    if (entries != null) result.entries.addAll(entries);
    if (error != null) result.error = error;
    return result;
  }

  GetPaginatedUtxosByAddressesResponseMessage._();

  factory GetPaginatedUtxosByAddressesResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPaginatedUtxosByAddressesResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPaginatedUtxosByAddressesResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<UtxosByAddressesEntry>(
        1, _omitFieldNames ? '' : 'entries', $pb.PbFieldType.PM,
        subBuilder: UtxosByAddressesEntry.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPaginatedUtxosByAddressesResponseMessage clone() =>
      GetPaginatedUtxosByAddressesResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPaginatedUtxosByAddressesResponseMessage copyWith(
          void Function(GetPaginatedUtxosByAddressesResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetPaginatedUtxosByAddressesResponseMessage))
          as GetPaginatedUtxosByAddressesResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPaginatedUtxosByAddressesResponseMessage create() =>
      GetPaginatedUtxosByAddressesResponseMessage._();
  @$core.override
  GetPaginatedUtxosByAddressesResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetPaginatedUtxosByAddressesResponseMessage>
      createRepeated() =>
          $pb.PbList<GetPaginatedUtxosByAddressesResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetPaginatedUtxosByAddressesResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetPaginatedUtxosByAddressesResponseMessage>(create);
  static GetPaginatedUtxosByAddressesResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<UtxosByAddressesEntry> get entries => $_getList(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetWalletUtxosRequestMessage requests the current UTXOs of an HD wallet, found by deriving its addresses
/// from its extended public keys - the receive (external) and change (internal) key chains - until gapLimit
/// addresses in a row hold no coin.
///
/// A single key is a single-sig wallet, scanned at m/<keyChain>/<index> in its P2PK, P2PKH and P2SH forms.
/// Several keys are a multisig wallet with minimumSignatures, scanned at m/<cosigner>/<keyChain>/<index>
/// for every cosigner. ecdsa selects ECDSA keys instead of Schnorr.
///
/// The index only knows current coins, so an address that was used and emptied counts as unused. Set
/// gapLimit above the longest run of emptied addresses the wallet may have; it defaults to 100.
///
/// This call is only available when this qdag was started with `--utxoindex`
class GetWalletUtxosRequestMessage extends $pb.GeneratedMessage {
  factory GetWalletUtxosRequestMessage({
    $core.Iterable<$core.String>? extendedPublicKeys,
    $core.int? minimumSignatures,
    $core.bool? ecdsa,
    $core.int? gapLimit,
    $core.int? limit,
  }) {
    final result = create();
    if (extendedPublicKeys != null)
      result.extendedPublicKeys.addAll(extendedPublicKeys);
    if (minimumSignatures != null) result.minimumSignatures = minimumSignatures;
    if (ecdsa != null) result.ecdsa = ecdsa;
    if (gapLimit != null) result.gapLimit = gapLimit;
    if (limit != null) result.limit = limit;
    return result;
  }

  GetWalletUtxosRequestMessage._();

  factory GetWalletUtxosRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetWalletUtxosRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetWalletUtxosRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'extendedPublicKeys',
        protoName: 'extendedPublicKeys')
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'minimumSignatures', $pb.PbFieldType.OU3,
        protoName: 'minimumSignatures')
    ..aOB(3, _omitFieldNames ? '' : 'ecdsa')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'gapLimit', $pb.PbFieldType.OU3,
        protoName: 'gapLimit')
    ..a<$core.int>(5, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWalletUtxosRequestMessage clone() =>
      GetWalletUtxosRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWalletUtxosRequestMessage copyWith(
          void Function(GetWalletUtxosRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetWalletUtxosRequestMessage))
          as GetWalletUtxosRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetWalletUtxosRequestMessage create() =>
      GetWalletUtxosRequestMessage._();
  @$core.override
  GetWalletUtxosRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetWalletUtxosRequestMessage> createRepeated() =>
      $pb.PbList<GetWalletUtxosRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetWalletUtxosRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetWalletUtxosRequestMessage>(create);
  static GetWalletUtxosRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get extendedPublicKeys => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get minimumSignatures => $_getIZ(1);
  @$pb.TagNumber(2)
  set minimumSignatures($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMinimumSignatures() => $_has(1);
  @$pb.TagNumber(2)
  void clearMinimumSignatures() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get ecdsa => $_getBF(2);
  @$pb.TagNumber(3)
  set ecdsa($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEcdsa() => $_has(2);
  @$pb.TagNumber(3)
  void clearEcdsa() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get gapLimit => $_getIZ(3);
  @$pb.TagNumber(4)
  set gapLimit($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGapLimit() => $_has(3);
  @$pb.TagNumber(4)
  void clearGapLimit() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get limit => $_getIZ(4);
  @$pb.TagNumber(5)
  set limit($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLimit() => $_has(4);
  @$pb.TagNumber(5)
  void clearLimit() => $_clearField(5);
}

class WalletUtxoEntry extends $pb.GeneratedMessage {
  factory WalletUtxoEntry({
    $core.String? address,
    RpcOutpoint? outpoint,
    RpcUtxoEntry? utxoEntry,
    $core.String? derivationPath,
  }) {
    final result = create();
    if (address != null) result.address = address;
    if (outpoint != null) result.outpoint = outpoint;
    if (utxoEntry != null) result.utxoEntry = utxoEntry;
    if (derivationPath != null) result.derivationPath = derivationPath;
    return result;
  }

  WalletUtxoEntry._();

  factory WalletUtxoEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory WalletUtxoEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WalletUtxoEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'address')
    ..aOM<RpcOutpoint>(2, _omitFieldNames ? '' : 'outpoint',
        subBuilder: RpcOutpoint.create)
    ..aOM<RpcUtxoEntry>(3, _omitFieldNames ? '' : 'utxoEntry',
        protoName: 'utxoEntry', subBuilder: RpcUtxoEntry.create)
    ..aOS(4, _omitFieldNames ? '' : 'derivationPath',
        protoName: 'derivationPath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WalletUtxoEntry clone() => WalletUtxoEntry()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WalletUtxoEntry copyWith(void Function(WalletUtxoEntry) updates) =>
      super.copyWith((message) => updates(message as WalletUtxoEntry))
          as WalletUtxoEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WalletUtxoEntry create() => WalletUtxoEntry._();
  @$core.override
  WalletUtxoEntry createEmptyInstance() => create();
  static $pb.PbList<WalletUtxoEntry> createRepeated() =>
      $pb.PbList<WalletUtxoEntry>();
  @$core.pragma('dart2js:noInline')
  static WalletUtxoEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WalletUtxoEntry>(create);
  static WalletUtxoEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get address => $_getSZ(0);
  @$pb.TagNumber(1)
  set address($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddress() => $_clearField(1);

  @$pb.TagNumber(2)
  RpcOutpoint get outpoint => $_getN(1);
  @$pb.TagNumber(2)
  set outpoint(RpcOutpoint value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOutpoint() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutpoint() => $_clearField(2);
  @$pb.TagNumber(2)
  RpcOutpoint ensureOutpoint() => $_ensure(1);

  @$pb.TagNumber(3)
  RpcUtxoEntry get utxoEntry => $_getN(2);
  @$pb.TagNumber(3)
  set utxoEntry(RpcUtxoEntry value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasUtxoEntry() => $_has(2);
  @$pb.TagNumber(3)
  void clearUtxoEntry() => $_clearField(3);
  @$pb.TagNumber(3)
  RpcUtxoEntry ensureUtxoEntry() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.String get derivationPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set derivationPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDerivationPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearDerivationPath() => $_clearField(4);
}

class GetWalletUtxosResponseMessage extends $pb.GeneratedMessage {
  factory GetWalletUtxosResponseMessage({
    $core.Iterable<WalletUtxoEntry>? entries,
    $core.int? scannedExternalIndexes,
    $core.int? scannedInternalIndexes,
    $core.bool? truncated,
    RPCError? error,
  }) {
    final result = create();
    if (entries != null) result.entries.addAll(entries);
    if (scannedExternalIndexes != null)
      result.scannedExternalIndexes = scannedExternalIndexes;
    if (scannedInternalIndexes != null)
      result.scannedInternalIndexes = scannedInternalIndexes;
    if (truncated != null) result.truncated = truncated;
    if (error != null) result.error = error;
    return result;
  }

  GetWalletUtxosResponseMessage._();

  factory GetWalletUtxosResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetWalletUtxosResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetWalletUtxosResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<WalletUtxoEntry>(
        1, _omitFieldNames ? '' : 'entries', $pb.PbFieldType.PM,
        subBuilder: WalletUtxoEntry.create)
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'scannedExternalIndexes', $pb.PbFieldType.OU3,
        protoName: 'scannedExternalIndexes')
    ..a<$core.int>(
        3, _omitFieldNames ? '' : 'scannedInternalIndexes', $pb.PbFieldType.OU3,
        protoName: 'scannedInternalIndexes')
    ..aOB(4, _omitFieldNames ? '' : 'truncated')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWalletUtxosResponseMessage clone() =>
      GetWalletUtxosResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWalletUtxosResponseMessage copyWith(
          void Function(GetWalletUtxosResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetWalletUtxosResponseMessage))
          as GetWalletUtxosResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetWalletUtxosResponseMessage create() =>
      GetWalletUtxosResponseMessage._();
  @$core.override
  GetWalletUtxosResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetWalletUtxosResponseMessage> createRepeated() =>
      $pb.PbList<GetWalletUtxosResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetWalletUtxosResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetWalletUtxosResponseMessage>(create);
  static GetWalletUtxosResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WalletUtxoEntry> get entries => $_getList(0);

  /// How many indexes of each key chain were scanned, per cosigner the largest.
  @$pb.TagNumber(2)
  $core.int get scannedExternalIndexes => $_getIZ(1);
  @$pb.TagNumber(2)
  set scannedExternalIndexes($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScannedExternalIndexes() => $_has(1);
  @$pb.TagNumber(2)
  void clearScannedExternalIndexes() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get scannedInternalIndexes => $_getIZ(2);
  @$pb.TagNumber(3)
  set scannedInternalIndexes($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasScannedInternalIndexes() => $_has(2);
  @$pb.TagNumber(3)
  void clearScannedInternalIndexes() => $_clearField(3);

  /// The scan stopped at the entry limit or the index cap, so the wallet may hold more coins than listed.
  @$pb.TagNumber(4)
  $core.bool get truncated => $_getBF(3);
  @$pb.TagNumber(4)
  set truncated($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTruncated() => $_has(3);
  @$pb.TagNumber(4)
  void clearTruncated() => $_clearField(4);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(4);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(4);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(4);
}

/// GetBalanceByAddressRequest returns the total balance in unspent transactions towards a given address
///
/// This call is only available when this qdag was started with `--utxoindex`
class GetBalanceByAddressRequestMessage extends $pb.GeneratedMessage {
  factory GetBalanceByAddressRequestMessage({
    $core.String? address,
  }) {
    final result = create();
    if (address != null) result.address = address;
    return result;
  }

  GetBalanceByAddressRequestMessage._();

  factory GetBalanceByAddressRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBalanceByAddressRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBalanceByAddressRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'address')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceByAddressRequestMessage clone() =>
      GetBalanceByAddressRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceByAddressRequestMessage copyWith(
          void Function(GetBalanceByAddressRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetBalanceByAddressRequestMessage))
          as GetBalanceByAddressRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBalanceByAddressRequestMessage create() =>
      GetBalanceByAddressRequestMessage._();
  @$core.override
  GetBalanceByAddressRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBalanceByAddressRequestMessage> createRepeated() =>
      $pb.PbList<GetBalanceByAddressRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBalanceByAddressRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBalanceByAddressRequestMessage>(
          create);
  static GetBalanceByAddressRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get address => $_getSZ(0);
  @$pb.TagNumber(1)
  set address($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddress() => $_clearField(1);
}

class GetBalanceByAddressResponseMessage extends $pb.GeneratedMessage {
  factory GetBalanceByAddressResponseMessage({
    $fixnum.Int64? balance,
    RPCError? error,
  }) {
    final result = create();
    if (balance != null) result.balance = balance;
    if (error != null) result.error = error;
    return result;
  }

  GetBalanceByAddressResponseMessage._();

  factory GetBalanceByAddressResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBalanceByAddressResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBalanceByAddressResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'balance', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceByAddressResponseMessage clone() =>
      GetBalanceByAddressResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalanceByAddressResponseMessage copyWith(
          void Function(GetBalanceByAddressResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetBalanceByAddressResponseMessage))
          as GetBalanceByAddressResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBalanceByAddressResponseMessage create() =>
      GetBalanceByAddressResponseMessage._();
  @$core.override
  GetBalanceByAddressResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBalanceByAddressResponseMessage> createRepeated() =>
      $pb.PbList<GetBalanceByAddressResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBalanceByAddressResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBalanceByAddressResponseMessage>(
          create);
  static GetBalanceByAddressResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get balance => $_getI64(0);
  @$pb.TagNumber(1)
  set balance($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBalance() => $_has(0);
  @$pb.TagNumber(1)
  void clearBalance() => $_clearField(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

class GetBalancesByAddressesRequestMessage extends $pb.GeneratedMessage {
  factory GetBalancesByAddressesRequestMessage({
    $core.Iterable<$core.String>? addresses,
  }) {
    final result = create();
    if (addresses != null) result.addresses.addAll(addresses);
    return result;
  }

  GetBalancesByAddressesRequestMessage._();

  factory GetBalancesByAddressesRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBalancesByAddressesRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBalancesByAddressesRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'addresses')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalancesByAddressesRequestMessage clone() =>
      GetBalancesByAddressesRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalancesByAddressesRequestMessage copyWith(
          void Function(GetBalancesByAddressesRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetBalancesByAddressesRequestMessage))
          as GetBalancesByAddressesRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBalancesByAddressesRequestMessage create() =>
      GetBalancesByAddressesRequestMessage._();
  @$core.override
  GetBalancesByAddressesRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBalancesByAddressesRequestMessage> createRepeated() =>
      $pb.PbList<GetBalancesByAddressesRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBalancesByAddressesRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetBalancesByAddressesRequestMessage>(create);
  static GetBalancesByAddressesRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addresses => $_getList(0);
}

class BalancesByAddressEntry extends $pb.GeneratedMessage {
  factory BalancesByAddressEntry({
    $core.String? address,
    $fixnum.Int64? balance,
    RPCError? error,
  }) {
    final result = create();
    if (address != null) result.address = address;
    if (balance != null) result.balance = balance;
    if (error != null) result.error = error;
    return result;
  }

  BalancesByAddressEntry._();

  factory BalancesByAddressEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BalancesByAddressEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BalancesByAddressEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'address')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'balance', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BalancesByAddressEntry clone() =>
      BalancesByAddressEntry()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BalancesByAddressEntry copyWith(
          void Function(BalancesByAddressEntry) updates) =>
      super.copyWith((message) => updates(message as BalancesByAddressEntry))
          as BalancesByAddressEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BalancesByAddressEntry create() => BalancesByAddressEntry._();
  @$core.override
  BalancesByAddressEntry createEmptyInstance() => create();
  static $pb.PbList<BalancesByAddressEntry> createRepeated() =>
      $pb.PbList<BalancesByAddressEntry>();
  @$core.pragma('dart2js:noInline')
  static BalancesByAddressEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BalancesByAddressEntry>(create);
  static BalancesByAddressEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get address => $_getSZ(0);
  @$pb.TagNumber(1)
  set address($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddress() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get balance => $_getI64(1);
  @$pb.TagNumber(2)
  set balance($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBalance() => $_has(1);
  @$pb.TagNumber(2)
  void clearBalance() => $_clearField(2);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(2);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(2);
}

class GetBalancesByAddressesResponseMessage extends $pb.GeneratedMessage {
  factory GetBalancesByAddressesResponseMessage({
    $core.Iterable<BalancesByAddressEntry>? entries,
    RPCError? error,
  }) {
    final result = create();
    if (entries != null) result.entries.addAll(entries);
    if (error != null) result.error = error;
    return result;
  }

  GetBalancesByAddressesResponseMessage._();

  factory GetBalancesByAddressesResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBalancesByAddressesResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBalancesByAddressesResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<BalancesByAddressEntry>(
        1, _omitFieldNames ? '' : 'entries', $pb.PbFieldType.PM,
        subBuilder: BalancesByAddressEntry.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalancesByAddressesResponseMessage clone() =>
      GetBalancesByAddressesResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBalancesByAddressesResponseMessage copyWith(
          void Function(GetBalancesByAddressesResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetBalancesByAddressesResponseMessage))
          as GetBalancesByAddressesResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBalancesByAddressesResponseMessage create() =>
      GetBalancesByAddressesResponseMessage._();
  @$core.override
  GetBalancesByAddressesResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBalancesByAddressesResponseMessage> createRepeated() =>
      $pb.PbList<GetBalancesByAddressesResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBalancesByAddressesResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetBalancesByAddressesResponseMessage>(create);
  static GetBalancesByAddressesResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BalancesByAddressEntry> get entries => $_getList(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

class GetUsableAddressesRequestMessage extends $pb.GeneratedMessage {
  factory GetUsableAddressesRequestMessage({
    $core.Iterable<$core.String>? addresses,
  }) {
    final result = create();
    if (addresses != null) result.addresses.addAll(addresses);
    return result;
  }

  GetUsableAddressesRequestMessage._();

  factory GetUsableAddressesRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetUsableAddressesRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUsableAddressesRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'addresses')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsableAddressesRequestMessage clone() =>
      GetUsableAddressesRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsableAddressesRequestMessage copyWith(
          void Function(GetUsableAddressesRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetUsableAddressesRequestMessage))
          as GetUsableAddressesRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetUsableAddressesRequestMessage create() =>
      GetUsableAddressesRequestMessage._();
  @$core.override
  GetUsableAddressesRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetUsableAddressesRequestMessage> createRepeated() =>
      $pb.PbList<GetUsableAddressesRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetUsableAddressesRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetUsableAddressesRequestMessage>(
          create);
  static GetUsableAddressesRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addresses => $_getList(0);
}

class GetUsableAddressesResponseMessage extends $pb.GeneratedMessage {
  factory GetUsableAddressesResponseMessage({
    $core.Iterable<$core.String>? addresses,
    RPCError? error,
  }) {
    final result = create();
    if (addresses != null) result.addresses.addAll(addresses);
    if (error != null) result.error = error;
    return result;
  }

  GetUsableAddressesResponseMessage._();

  factory GetUsableAddressesResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetUsableAddressesResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUsableAddressesResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'addresses')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsableAddressesResponseMessage clone() =>
      GetUsableAddressesResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUsableAddressesResponseMessage copyWith(
          void Function(GetUsableAddressesResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetUsableAddressesResponseMessage))
          as GetUsableAddressesResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetUsableAddressesResponseMessage create() =>
      GetUsableAddressesResponseMessage._();
  @$core.override
  GetUsableAddressesResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetUsableAddressesResponseMessage> createRepeated() =>
      $pb.PbList<GetUsableAddressesResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetUsableAddressesResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetUsableAddressesResponseMessage>(
          create);
  static GetUsableAddressesResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addresses => $_getList(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetVirtualSelectedParentBlueScoreRequestMessage requests the blue score of the current selected parent
/// of the virtual block.
class GetVirtualSelectedParentBlueScoreRequestMessage
    extends $pb.GeneratedMessage {
  factory GetVirtualSelectedParentBlueScoreRequestMessage() => create();

  GetVirtualSelectedParentBlueScoreRequestMessage._();

  factory GetVirtualSelectedParentBlueScoreRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetVirtualSelectedParentBlueScoreRequestMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'GetVirtualSelectedParentBlueScoreRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVirtualSelectedParentBlueScoreRequestMessage clone() =>
      GetVirtualSelectedParentBlueScoreRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVirtualSelectedParentBlueScoreRequestMessage copyWith(
          void Function(GetVirtualSelectedParentBlueScoreRequestMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as GetVirtualSelectedParentBlueScoreRequestMessage))
          as GetVirtualSelectedParentBlueScoreRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetVirtualSelectedParentBlueScoreRequestMessage create() =>
      GetVirtualSelectedParentBlueScoreRequestMessage._();
  @$core.override
  GetVirtualSelectedParentBlueScoreRequestMessage createEmptyInstance() =>
      create();
  static $pb.PbList<GetVirtualSelectedParentBlueScoreRequestMessage>
      createRepeated() =>
          $pb.PbList<GetVirtualSelectedParentBlueScoreRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetVirtualSelectedParentBlueScoreRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetVirtualSelectedParentBlueScoreRequestMessage>(create);
  static GetVirtualSelectedParentBlueScoreRequestMessage? _defaultInstance;
}

class GetVirtualSelectedParentBlueScoreResponseMessage
    extends $pb.GeneratedMessage {
  factory GetVirtualSelectedParentBlueScoreResponseMessage({
    $fixnum.Int64? blueScore,
    RPCError? error,
  }) {
    final result = create();
    if (blueScore != null) result.blueScore = blueScore;
    if (error != null) result.error = error;
    return result;
  }

  GetVirtualSelectedParentBlueScoreResponseMessage._();

  factory GetVirtualSelectedParentBlueScoreResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetVirtualSelectedParentBlueScoreResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'GetVirtualSelectedParentBlueScoreResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'blueScore', $pb.PbFieldType.OU6,
        protoName: 'blueScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVirtualSelectedParentBlueScoreResponseMessage clone() =>
      GetVirtualSelectedParentBlueScoreResponseMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetVirtualSelectedParentBlueScoreResponseMessage copyWith(
          void Function(GetVirtualSelectedParentBlueScoreResponseMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as GetVirtualSelectedParentBlueScoreResponseMessage))
          as GetVirtualSelectedParentBlueScoreResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetVirtualSelectedParentBlueScoreResponseMessage create() =>
      GetVirtualSelectedParentBlueScoreResponseMessage._();
  @$core.override
  GetVirtualSelectedParentBlueScoreResponseMessage createEmptyInstance() =>
      create();
  static $pb.PbList<GetVirtualSelectedParentBlueScoreResponseMessage>
      createRepeated() =>
          $pb.PbList<GetVirtualSelectedParentBlueScoreResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetVirtualSelectedParentBlueScoreResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetVirtualSelectedParentBlueScoreResponseMessage>(create);
  static GetVirtualSelectedParentBlueScoreResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get blueScore => $_getI64(0);
  @$pb.TagNumber(1)
  set blueScore($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBlueScore() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlueScore() => $_clearField(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// NotifyVirtualSelectedParentBlueScoreChangedRequestMessage registers this connection for
/// virtualSelectedParentBlueScoreChanged notifications.
///
/// See: VirtualSelectedParentBlueScoreChangedNotificationMessage
class NotifyVirtualSelectedParentBlueScoreChangedRequestMessage
    extends $pb.GeneratedMessage {
  factory NotifyVirtualSelectedParentBlueScoreChangedRequestMessage() =>
      create();

  NotifyVirtualSelectedParentBlueScoreChangedRequestMessage._();

  factory NotifyVirtualSelectedParentBlueScoreChangedRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyVirtualSelectedParentBlueScoreChangedRequestMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'NotifyVirtualSelectedParentBlueScoreChangedRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualSelectedParentBlueScoreChangedRequestMessage clone() =>
      NotifyVirtualSelectedParentBlueScoreChangedRequestMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualSelectedParentBlueScoreChangedRequestMessage copyWith(
          void Function(
                  NotifyVirtualSelectedParentBlueScoreChangedRequestMessage)
              updates) =>
      super.copyWith((message) => updates(message
              as NotifyVirtualSelectedParentBlueScoreChangedRequestMessage))
          as NotifyVirtualSelectedParentBlueScoreChangedRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyVirtualSelectedParentBlueScoreChangedRequestMessage create() =>
      NotifyVirtualSelectedParentBlueScoreChangedRequestMessage._();
  @$core.override
  NotifyVirtualSelectedParentBlueScoreChangedRequestMessage
      createEmptyInstance() => create();
  static $pb.PbList<NotifyVirtualSelectedParentBlueScoreChangedRequestMessage>
      createRepeated() => $pb.PbList<
          NotifyVirtualSelectedParentBlueScoreChangedRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyVirtualSelectedParentBlueScoreChangedRequestMessage
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyVirtualSelectedParentBlueScoreChangedRequestMessage>(create);
  static NotifyVirtualSelectedParentBlueScoreChangedRequestMessage?
      _defaultInstance;
}

class NotifyVirtualSelectedParentBlueScoreChangedResponseMessage
    extends $pb.GeneratedMessage {
  factory NotifyVirtualSelectedParentBlueScoreChangedResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  NotifyVirtualSelectedParentBlueScoreChangedResponseMessage._();

  factory NotifyVirtualSelectedParentBlueScoreChangedResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyVirtualSelectedParentBlueScoreChangedResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'NotifyVirtualSelectedParentBlueScoreChangedResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualSelectedParentBlueScoreChangedResponseMessage clone() =>
      NotifyVirtualSelectedParentBlueScoreChangedResponseMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualSelectedParentBlueScoreChangedResponseMessage copyWith(
          void Function(
                  NotifyVirtualSelectedParentBlueScoreChangedResponseMessage)
              updates) =>
      super.copyWith((message) => updates(message
              as NotifyVirtualSelectedParentBlueScoreChangedResponseMessage))
          as NotifyVirtualSelectedParentBlueScoreChangedResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyVirtualSelectedParentBlueScoreChangedResponseMessage create() =>
      NotifyVirtualSelectedParentBlueScoreChangedResponseMessage._();
  @$core.override
  NotifyVirtualSelectedParentBlueScoreChangedResponseMessage
      createEmptyInstance() => create();
  static $pb.PbList<NotifyVirtualSelectedParentBlueScoreChangedResponseMessage>
      createRepeated() => $pb.PbList<
          NotifyVirtualSelectedParentBlueScoreChangedResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyVirtualSelectedParentBlueScoreChangedResponseMessage
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyVirtualSelectedParentBlueScoreChangedResponseMessage>(create);
  static NotifyVirtualSelectedParentBlueScoreChangedResponseMessage?
      _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// VirtualSelectedParentBlueScoreChangedNotificationMessage is sent whenever the blue score
/// of the virtual's selected parent changes.
///
/// See NotifyVirtualSelectedParentBlueScoreChangedRequestMessage
class VirtualSelectedParentBlueScoreChangedNotificationMessage
    extends $pb.GeneratedMessage {
  factory VirtualSelectedParentBlueScoreChangedNotificationMessage({
    $fixnum.Int64? virtualSelectedParentBlueScore,
  }) {
    final result = create();
    if (virtualSelectedParentBlueScore != null)
      result.virtualSelectedParentBlueScore = virtualSelectedParentBlueScore;
    return result;
  }

  VirtualSelectedParentBlueScoreChangedNotificationMessage._();

  factory VirtualSelectedParentBlueScoreChangedNotificationMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VirtualSelectedParentBlueScoreChangedNotificationMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'VirtualSelectedParentBlueScoreChangedNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1,
        _omitFieldNames ? '' : 'virtualSelectedParentBlueScore',
        $pb.PbFieldType.OU6,
        protoName: 'virtualSelectedParentBlueScore',
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VirtualSelectedParentBlueScoreChangedNotificationMessage clone() =>
      VirtualSelectedParentBlueScoreChangedNotificationMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VirtualSelectedParentBlueScoreChangedNotificationMessage copyWith(
          void Function(
                  VirtualSelectedParentBlueScoreChangedNotificationMessage)
              updates) =>
      super.copyWith((message) => updates(message
              as VirtualSelectedParentBlueScoreChangedNotificationMessage))
          as VirtualSelectedParentBlueScoreChangedNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VirtualSelectedParentBlueScoreChangedNotificationMessage create() =>
      VirtualSelectedParentBlueScoreChangedNotificationMessage._();
  @$core.override
  VirtualSelectedParentBlueScoreChangedNotificationMessage
      createEmptyInstance() => create();
  static $pb.PbList<VirtualSelectedParentBlueScoreChangedNotificationMessage>
      createRepeated() => $pb.PbList<
          VirtualSelectedParentBlueScoreChangedNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static VirtualSelectedParentBlueScoreChangedNotificationMessage
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          VirtualSelectedParentBlueScoreChangedNotificationMessage>(create);
  static VirtualSelectedParentBlueScoreChangedNotificationMessage?
      _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get virtualSelectedParentBlueScore => $_getI64(0);
  @$pb.TagNumber(1)
  set virtualSelectedParentBlueScore($fixnum.Int64 value) =>
      $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVirtualSelectedParentBlueScore() => $_has(0);
  @$pb.TagNumber(1)
  void clearVirtualSelectedParentBlueScore() => $_clearField(1);
}

/// NotifyVirtualDaaScoreChangedRequestMessage registers this connection for
/// virtualDaaScoreChanged notifications.
///
/// See: VirtualDaaScoreChangedNotificationMessage
class NotifyVirtualDaaScoreChangedRequestMessage extends $pb.GeneratedMessage {
  factory NotifyVirtualDaaScoreChangedRequestMessage() => create();

  NotifyVirtualDaaScoreChangedRequestMessage._();

  factory NotifyVirtualDaaScoreChangedRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyVirtualDaaScoreChangedRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyVirtualDaaScoreChangedRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualDaaScoreChangedRequestMessage clone() =>
      NotifyVirtualDaaScoreChangedRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualDaaScoreChangedRequestMessage copyWith(
          void Function(NotifyVirtualDaaScoreChangedRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NotifyVirtualDaaScoreChangedRequestMessage))
          as NotifyVirtualDaaScoreChangedRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyVirtualDaaScoreChangedRequestMessage create() =>
      NotifyVirtualDaaScoreChangedRequestMessage._();
  @$core.override
  NotifyVirtualDaaScoreChangedRequestMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyVirtualDaaScoreChangedRequestMessage>
      createRepeated() =>
          $pb.PbList<NotifyVirtualDaaScoreChangedRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyVirtualDaaScoreChangedRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyVirtualDaaScoreChangedRequestMessage>(create);
  static NotifyVirtualDaaScoreChangedRequestMessage? _defaultInstance;
}

class NotifyVirtualDaaScoreChangedResponseMessage extends $pb.GeneratedMessage {
  factory NotifyVirtualDaaScoreChangedResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  NotifyVirtualDaaScoreChangedResponseMessage._();

  factory NotifyVirtualDaaScoreChangedResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyVirtualDaaScoreChangedResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyVirtualDaaScoreChangedResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualDaaScoreChangedResponseMessage clone() =>
      NotifyVirtualDaaScoreChangedResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyVirtualDaaScoreChangedResponseMessage copyWith(
          void Function(NotifyVirtualDaaScoreChangedResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NotifyVirtualDaaScoreChangedResponseMessage))
          as NotifyVirtualDaaScoreChangedResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyVirtualDaaScoreChangedResponseMessage create() =>
      NotifyVirtualDaaScoreChangedResponseMessage._();
  @$core.override
  NotifyVirtualDaaScoreChangedResponseMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyVirtualDaaScoreChangedResponseMessage>
      createRepeated() =>
          $pb.PbList<NotifyVirtualDaaScoreChangedResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyVirtualDaaScoreChangedResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyVirtualDaaScoreChangedResponseMessage>(create);
  static NotifyVirtualDaaScoreChangedResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// VirtualDaaScoreChangedNotificationMessage is sent whenever the DAA score
/// of the virtual changes.
///
/// See NotifyVirtualDaaScoreChangedRequestMessage
class VirtualDaaScoreChangedNotificationMessage extends $pb.GeneratedMessage {
  factory VirtualDaaScoreChangedNotificationMessage({
    $fixnum.Int64? virtualDaaScore,
  }) {
    final result = create();
    if (virtualDaaScore != null) result.virtualDaaScore = virtualDaaScore;
    return result;
  }

  VirtualDaaScoreChangedNotificationMessage._();

  factory VirtualDaaScoreChangedNotificationMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory VirtualDaaScoreChangedNotificationMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'VirtualDaaScoreChangedNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'virtualDaaScore', $pb.PbFieldType.OU6,
        protoName: 'virtualDaaScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VirtualDaaScoreChangedNotificationMessage clone() =>
      VirtualDaaScoreChangedNotificationMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  VirtualDaaScoreChangedNotificationMessage copyWith(
          void Function(VirtualDaaScoreChangedNotificationMessage) updates) =>
      super.copyWith((message) =>
              updates(message as VirtualDaaScoreChangedNotificationMessage))
          as VirtualDaaScoreChangedNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VirtualDaaScoreChangedNotificationMessage create() =>
      VirtualDaaScoreChangedNotificationMessage._();
  @$core.override
  VirtualDaaScoreChangedNotificationMessage createEmptyInstance() => create();
  static $pb.PbList<VirtualDaaScoreChangedNotificationMessage>
      createRepeated() =>
          $pb.PbList<VirtualDaaScoreChangedNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static VirtualDaaScoreChangedNotificationMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          VirtualDaaScoreChangedNotificationMessage>(create);
  static VirtualDaaScoreChangedNotificationMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get virtualDaaScore => $_getI64(0);
  @$pb.TagNumber(1)
  set virtualDaaScore($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVirtualDaaScore() => $_has(0);
  @$pb.TagNumber(1)
  void clearVirtualDaaScore() => $_clearField(1);
}

/// NotifyPruningPointUTXOSetOverrideRequestMessage registers this connection for
/// pruning point UTXO set override notifications.
///
/// This call is only available when this qdag was started with `--utxoindex`
///
/// See: NotifyPruningPointUTXOSetOverrideResponseMessage
class NotifyPruningPointUTXOSetOverrideRequestMessage
    extends $pb.GeneratedMessage {
  factory NotifyPruningPointUTXOSetOverrideRequestMessage() => create();

  NotifyPruningPointUTXOSetOverrideRequestMessage._();

  factory NotifyPruningPointUTXOSetOverrideRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyPruningPointUTXOSetOverrideRequestMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'NotifyPruningPointUTXOSetOverrideRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyPruningPointUTXOSetOverrideRequestMessage clone() =>
      NotifyPruningPointUTXOSetOverrideRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyPruningPointUTXOSetOverrideRequestMessage copyWith(
          void Function(NotifyPruningPointUTXOSetOverrideRequestMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as NotifyPruningPointUTXOSetOverrideRequestMessage))
          as NotifyPruningPointUTXOSetOverrideRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyPruningPointUTXOSetOverrideRequestMessage create() =>
      NotifyPruningPointUTXOSetOverrideRequestMessage._();
  @$core.override
  NotifyPruningPointUTXOSetOverrideRequestMessage createEmptyInstance() =>
      create();
  static $pb.PbList<NotifyPruningPointUTXOSetOverrideRequestMessage>
      createRepeated() =>
          $pb.PbList<NotifyPruningPointUTXOSetOverrideRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyPruningPointUTXOSetOverrideRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyPruningPointUTXOSetOverrideRequestMessage>(create);
  static NotifyPruningPointUTXOSetOverrideRequestMessage? _defaultInstance;
}

class NotifyPruningPointUTXOSetOverrideResponseMessage
    extends $pb.GeneratedMessage {
  factory NotifyPruningPointUTXOSetOverrideResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  NotifyPruningPointUTXOSetOverrideResponseMessage._();

  factory NotifyPruningPointUTXOSetOverrideResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyPruningPointUTXOSetOverrideResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'NotifyPruningPointUTXOSetOverrideResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyPruningPointUTXOSetOverrideResponseMessage clone() =>
      NotifyPruningPointUTXOSetOverrideResponseMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyPruningPointUTXOSetOverrideResponseMessage copyWith(
          void Function(NotifyPruningPointUTXOSetOverrideResponseMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as NotifyPruningPointUTXOSetOverrideResponseMessage))
          as NotifyPruningPointUTXOSetOverrideResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyPruningPointUTXOSetOverrideResponseMessage create() =>
      NotifyPruningPointUTXOSetOverrideResponseMessage._();
  @$core.override
  NotifyPruningPointUTXOSetOverrideResponseMessage createEmptyInstance() =>
      create();
  static $pb.PbList<NotifyPruningPointUTXOSetOverrideResponseMessage>
      createRepeated() =>
          $pb.PbList<NotifyPruningPointUTXOSetOverrideResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyPruningPointUTXOSetOverrideResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyPruningPointUTXOSetOverrideResponseMessage>(create);
  static NotifyPruningPointUTXOSetOverrideResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// PruningPointUTXOSetOverrideNotificationMessage is sent whenever the UTXO index
/// resets due to pruning point change via IBD.
///
/// See NotifyPruningPointUTXOSetOverrideRequestMessage
class PruningPointUTXOSetOverrideNotificationMessage
    extends $pb.GeneratedMessage {
  factory PruningPointUTXOSetOverrideNotificationMessage() => create();

  PruningPointUTXOSetOverrideNotificationMessage._();

  factory PruningPointUTXOSetOverrideNotificationMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PruningPointUTXOSetOverrideNotificationMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PruningPointUTXOSetOverrideNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointUTXOSetOverrideNotificationMessage clone() =>
      PruningPointUTXOSetOverrideNotificationMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PruningPointUTXOSetOverrideNotificationMessage copyWith(
          void Function(PruningPointUTXOSetOverrideNotificationMessage)
              updates) =>
      super.copyWith((message) => updates(
              message as PruningPointUTXOSetOverrideNotificationMessage))
          as PruningPointUTXOSetOverrideNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PruningPointUTXOSetOverrideNotificationMessage create() =>
      PruningPointUTXOSetOverrideNotificationMessage._();
  @$core.override
  PruningPointUTXOSetOverrideNotificationMessage createEmptyInstance() =>
      create();
  static $pb.PbList<PruningPointUTXOSetOverrideNotificationMessage>
      createRepeated() =>
          $pb.PbList<PruningPointUTXOSetOverrideNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static PruningPointUTXOSetOverrideNotificationMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          PruningPointUTXOSetOverrideNotificationMessage>(create);
  static PruningPointUTXOSetOverrideNotificationMessage? _defaultInstance;
}

/// StopNotifyingPruningPointUTXOSetOverrideRequestMessage unregisters this connection for
/// pruning point UTXO set override notifications.
///
/// This call is only available when this qdag was started with `--utxoindex`
///
/// See: PruningPointUTXOSetOverrideNotificationMessage
class StopNotifyingPruningPointUTXOSetOverrideRequestMessage
    extends $pb.GeneratedMessage {
  factory StopNotifyingPruningPointUTXOSetOverrideRequestMessage() => create();

  StopNotifyingPruningPointUTXOSetOverrideRequestMessage._();

  factory StopNotifyingPruningPointUTXOSetOverrideRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory StopNotifyingPruningPointUTXOSetOverrideRequestMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'StopNotifyingPruningPointUTXOSetOverrideRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopNotifyingPruningPointUTXOSetOverrideRequestMessage clone() =>
      StopNotifyingPruningPointUTXOSetOverrideRequestMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopNotifyingPruningPointUTXOSetOverrideRequestMessage copyWith(
          void Function(StopNotifyingPruningPointUTXOSetOverrideRequestMessage)
              updates) =>
      super.copyWith((message) => updates(message
              as StopNotifyingPruningPointUTXOSetOverrideRequestMessage))
          as StopNotifyingPruningPointUTXOSetOverrideRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StopNotifyingPruningPointUTXOSetOverrideRequestMessage create() =>
      StopNotifyingPruningPointUTXOSetOverrideRequestMessage._();
  @$core.override
  StopNotifyingPruningPointUTXOSetOverrideRequestMessage
      createEmptyInstance() => create();
  static $pb.PbList<StopNotifyingPruningPointUTXOSetOverrideRequestMessage>
      createRepeated() =>
          $pb.PbList<StopNotifyingPruningPointUTXOSetOverrideRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static StopNotifyingPruningPointUTXOSetOverrideRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          StopNotifyingPruningPointUTXOSetOverrideRequestMessage>(create);
  static StopNotifyingPruningPointUTXOSetOverrideRequestMessage?
      _defaultInstance;
}

class StopNotifyingPruningPointUTXOSetOverrideResponseMessage
    extends $pb.GeneratedMessage {
  factory StopNotifyingPruningPointUTXOSetOverrideResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  StopNotifyingPruningPointUTXOSetOverrideResponseMessage._();

  factory StopNotifyingPruningPointUTXOSetOverrideResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory StopNotifyingPruningPointUTXOSetOverrideResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'StopNotifyingPruningPointUTXOSetOverrideResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopNotifyingPruningPointUTXOSetOverrideResponseMessage clone() =>
      StopNotifyingPruningPointUTXOSetOverrideResponseMessage()
        ..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopNotifyingPruningPointUTXOSetOverrideResponseMessage copyWith(
          void Function(StopNotifyingPruningPointUTXOSetOverrideResponseMessage)
              updates) =>
      super.copyWith((message) => updates(message
              as StopNotifyingPruningPointUTXOSetOverrideResponseMessage))
          as StopNotifyingPruningPointUTXOSetOverrideResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StopNotifyingPruningPointUTXOSetOverrideResponseMessage create() =>
      StopNotifyingPruningPointUTXOSetOverrideResponseMessage._();
  @$core.override
  StopNotifyingPruningPointUTXOSetOverrideResponseMessage
      createEmptyInstance() => create();
  static $pb.PbList<StopNotifyingPruningPointUTXOSetOverrideResponseMessage>
      createRepeated() =>
          $pb.PbList<StopNotifyingPruningPointUTXOSetOverrideResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static StopNotifyingPruningPointUTXOSetOverrideResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          StopNotifyingPruningPointUTXOSetOverrideResponseMessage>(create);
  static StopNotifyingPruningPointUTXOSetOverrideResponseMessage?
      _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// BanRequestMessage bans the given ip.
class BanRequestMessage extends $pb.GeneratedMessage {
  factory BanRequestMessage({
    $core.String? ip,
  }) {
    final result = create();
    if (ip != null) result.ip = ip;
    return result;
  }

  BanRequestMessage._();

  factory BanRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BanRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BanRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'ip')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BanRequestMessage clone() => BanRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BanRequestMessage copyWith(void Function(BanRequestMessage) updates) =>
      super.copyWith((message) => updates(message as BanRequestMessage))
          as BanRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BanRequestMessage create() => BanRequestMessage._();
  @$core.override
  BanRequestMessage createEmptyInstance() => create();
  static $pb.PbList<BanRequestMessage> createRepeated() =>
      $pb.PbList<BanRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static BanRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BanRequestMessage>(create);
  static BanRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ip => $_getSZ(0);
  @$pb.TagNumber(1)
  set ip($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearIp() => $_clearField(1);
}

class BanResponseMessage extends $pb.GeneratedMessage {
  factory BanResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  BanResponseMessage._();

  factory BanResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BanResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BanResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BanResponseMessage clone() => BanResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BanResponseMessage copyWith(void Function(BanResponseMessage) updates) =>
      super.copyWith((message) => updates(message as BanResponseMessage))
          as BanResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BanResponseMessage create() => BanResponseMessage._();
  @$core.override
  BanResponseMessage createEmptyInstance() => create();
  static $pb.PbList<BanResponseMessage> createRepeated() =>
      $pb.PbList<BanResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static BanResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BanResponseMessage>(create);
  static BanResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// UnbanRequestMessage unbans the given ip.
class UnbanRequestMessage extends $pb.GeneratedMessage {
  factory UnbanRequestMessage({
    $core.String? ip,
  }) {
    final result = create();
    if (ip != null) result.ip = ip;
    return result;
  }

  UnbanRequestMessage._();

  factory UnbanRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UnbanRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnbanRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'ip')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnbanRequestMessage clone() => UnbanRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnbanRequestMessage copyWith(void Function(UnbanRequestMessage) updates) =>
      super.copyWith((message) => updates(message as UnbanRequestMessage))
          as UnbanRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UnbanRequestMessage create() => UnbanRequestMessage._();
  @$core.override
  UnbanRequestMessage createEmptyInstance() => create();
  static $pb.PbList<UnbanRequestMessage> createRepeated() =>
      $pb.PbList<UnbanRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static UnbanRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnbanRequestMessage>(create);
  static UnbanRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get ip => $_getSZ(0);
  @$pb.TagNumber(1)
  set ip($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIp() => $_has(0);
  @$pb.TagNumber(1)
  void clearIp() => $_clearField(1);
}

class UnbanResponseMessage extends $pb.GeneratedMessage {
  factory UnbanResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  UnbanResponseMessage._();

  factory UnbanResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UnbanResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnbanResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnbanResponseMessage clone() =>
      UnbanResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnbanResponseMessage copyWith(void Function(UnbanResponseMessage) updates) =>
      super.copyWith((message) => updates(message as UnbanResponseMessage))
          as UnbanResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UnbanResponseMessage create() => UnbanResponseMessage._();
  @$core.override
  UnbanResponseMessage createEmptyInstance() => create();
  static $pb.PbList<UnbanResponseMessage> createRepeated() =>
      $pb.PbList<UnbanResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static UnbanResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnbanResponseMessage>(create);
  static UnbanResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// GetInfoRequestMessage returns info about the node.
class GetInfoRequestMessage extends $pb.GeneratedMessage {
  factory GetInfoRequestMessage() => create();

  GetInfoRequestMessage._();

  factory GetInfoRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetInfoRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetInfoRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetInfoRequestMessage clone() =>
      GetInfoRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetInfoRequestMessage copyWith(
          void Function(GetInfoRequestMessage) updates) =>
      super.copyWith((message) => updates(message as GetInfoRequestMessage))
          as GetInfoRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetInfoRequestMessage create() => GetInfoRequestMessage._();
  @$core.override
  GetInfoRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetInfoRequestMessage> createRepeated() =>
      $pb.PbList<GetInfoRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetInfoRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetInfoRequestMessage>(create);
  static GetInfoRequestMessage? _defaultInstance;
}

class GetInfoResponseMessage extends $pb.GeneratedMessage {
  factory GetInfoResponseMessage({
    $core.String? p2pId,
    $fixnum.Int64? mempoolSize,
    $core.String? serverVersion,
    $core.bool? isUtxoIndexed,
    $core.bool? isSynced,
    $core.bool? isUtxoSetVerified,
    $fixnum.Int64? circulatingSompiSupply,
    $fixnum.Int64? referenceSompiSupply,
    $core.String? referenceSupplyDescription,
    RPCError? error,
  }) {
    final result = create();
    if (p2pId != null) result.p2pId = p2pId;
    if (mempoolSize != null) result.mempoolSize = mempoolSize;
    if (serverVersion != null) result.serverVersion = serverVersion;
    if (isUtxoIndexed != null) result.isUtxoIndexed = isUtxoIndexed;
    if (isSynced != null) result.isSynced = isSynced;
    if (isUtxoSetVerified != null) result.isUtxoSetVerified = isUtxoSetVerified;
    if (circulatingSompiSupply != null)
      result.circulatingSompiSupply = circulatingSompiSupply;
    if (referenceSompiSupply != null)
      result.referenceSompiSupply = referenceSompiSupply;
    if (referenceSupplyDescription != null)
      result.referenceSupplyDescription = referenceSupplyDescription;
    if (error != null) result.error = error;
    return result;
  }

  GetInfoResponseMessage._();

  factory GetInfoResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetInfoResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetInfoResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'p2pId', protoName: 'p2pId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'mempoolSize', $pb.PbFieldType.OU6,
        protoName: 'mempoolSize', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'serverVersion', protoName: 'serverVersion')
    ..aOB(4, _omitFieldNames ? '' : 'isUtxoIndexed', protoName: 'isUtxoIndexed')
    ..aOB(5, _omitFieldNames ? '' : 'isSynced', protoName: 'isSynced')
    ..aOB(6, _omitFieldNames ? '' : 'isUtxoSetVerified',
        protoName: 'isUtxoSetVerified')
    ..a<$fixnum.Int64>(
        7, _omitFieldNames ? '' : 'circulatingSompiSupply', $pb.PbFieldType.OU6,
        protoName: 'circulatingSompiSupply', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'referenceSompiSupply', $pb.PbFieldType.OU6,
        protoName: 'referenceSompiSupply', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(9, _omitFieldNames ? '' : 'referenceSupplyDescription',
        protoName: 'referenceSupplyDescription')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetInfoResponseMessage clone() =>
      GetInfoResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetInfoResponseMessage copyWith(
          void Function(GetInfoResponseMessage) updates) =>
      super.copyWith((message) => updates(message as GetInfoResponseMessage))
          as GetInfoResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetInfoResponseMessage create() => GetInfoResponseMessage._();
  @$core.override
  GetInfoResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetInfoResponseMessage> createRepeated() =>
      $pb.PbList<GetInfoResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetInfoResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetInfoResponseMessage>(create);
  static GetInfoResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get p2pId => $_getSZ(0);
  @$pb.TagNumber(1)
  set p2pId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasP2pId() => $_has(0);
  @$pb.TagNumber(1)
  void clearP2pId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get mempoolSize => $_getI64(1);
  @$pb.TagNumber(2)
  set mempoolSize($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMempoolSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearMempoolSize() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get serverVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set serverVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasServerVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearServerVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isUtxoIndexed => $_getBF(3);
  @$pb.TagNumber(4)
  set isUtxoIndexed($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsUtxoIndexed() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsUtxoIndexed() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isSynced => $_getBF(4);
  @$pb.TagNumber(5)
  set isSynced($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsSynced() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsSynced() => $_clearField(5);

  /// True only when this node's pruning point UTXO set hashes to the UTXO commitment in the pruning
  /// point's own header. False means the node's UTXO set - and the balances and transaction verdicts
  /// derived from it - may disagree with the network, OR that the node could not check. Both are
  /// reasons not to trust it, so they share an answer. A server too old to know about this field
  /// leaves it false, which is the safe reading.
  @$pb.TagNumber(6)
  $core.bool get isUtxoSetVerified => $_getBF(5);
  @$pb.TagNumber(6)
  set isUtxoSetVerified($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsUtxoSetVerified() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsUtxoSetVerified() => $_clearField(6);

  /// The circulating supply this node currently holds, and the supply of a fixed published snapshot
  /// to compare it against - balances-20260801-00, 2026-08-01 00:00 UTC. Both are in sompi and both
  /// are zero when the node runs without --utxoindex or while the index is resyncing.
  ///
  /// The growth between them is NOT a health verdict on its own: coinbase emission adds supply
  /// continuously, so every healthy node exceeds a past snapshot and grows every second. It is for
  /// comparing nodes. Two nodes that agree with the network agree with each other; a node whose UTXO
  /// set has gained coins that do not exist reports more than its peers at the same DAA score, and one
  /// that has lost coins reports less. The reference is sent too so that nodes built from different
  /// revisions cannot be compared against different baselines unnoticed.
  @$pb.TagNumber(7)
  $fixnum.Int64 get circulatingSompiSupply => $_getI64(6);
  @$pb.TagNumber(7)
  set circulatingSompiSupply($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCirculatingSompiSupply() => $_has(6);
  @$pb.TagNumber(7)
  void clearCirculatingSompiSupply() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get referenceSompiSupply => $_getI64(7);
  @$pb.TagNumber(8)
  set referenceSompiSupply($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasReferenceSompiSupply() => $_has(7);
  @$pb.TagNumber(8)
  void clearReferenceSompiSupply() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get referenceSupplyDescription => $_getSZ(8);
  @$pb.TagNumber(9)
  set referenceSupplyDescription($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasReferenceSupplyDescription() => $_has(8);
  @$pb.TagNumber(9)
  void clearReferenceSupplyDescription() => $_clearField(9);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(9);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(9);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(9);
}

class EstimateNetworkHashesPerSecondRequestMessage
    extends $pb.GeneratedMessage {
  factory EstimateNetworkHashesPerSecondRequestMessage({
    $core.int? windowSize,
    $core.String? startHash,
  }) {
    final result = create();
    if (windowSize != null) result.windowSize = windowSize;
    if (startHash != null) result.startHash = startHash;
    return result;
  }

  EstimateNetworkHashesPerSecondRequestMessage._();

  factory EstimateNetworkHashesPerSecondRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory EstimateNetworkHashesPerSecondRequestMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EstimateNetworkHashesPerSecondRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'windowSize', $pb.PbFieldType.OU3,
        protoName: 'windowSize')
    ..aOS(2, _omitFieldNames ? '' : 'startHash', protoName: 'startHash')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EstimateNetworkHashesPerSecondRequestMessage clone() =>
      EstimateNetworkHashesPerSecondRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EstimateNetworkHashesPerSecondRequestMessage copyWith(
          void Function(EstimateNetworkHashesPerSecondRequestMessage)
              updates) =>
      super.copyWith((message) =>
              updates(message as EstimateNetworkHashesPerSecondRequestMessage))
          as EstimateNetworkHashesPerSecondRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EstimateNetworkHashesPerSecondRequestMessage create() =>
      EstimateNetworkHashesPerSecondRequestMessage._();
  @$core.override
  EstimateNetworkHashesPerSecondRequestMessage createEmptyInstance() =>
      create();
  static $pb.PbList<EstimateNetworkHashesPerSecondRequestMessage>
      createRepeated() =>
          $pb.PbList<EstimateNetworkHashesPerSecondRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static EstimateNetworkHashesPerSecondRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          EstimateNetworkHashesPerSecondRequestMessage>(create);
  static EstimateNetworkHashesPerSecondRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get windowSize => $_getIZ(0);
  @$pb.TagNumber(1)
  set windowSize($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWindowSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearWindowSize() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get startHash => $_getSZ(1);
  @$pb.TagNumber(2)
  set startHash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartHash() => $_clearField(2);
}

class EstimateNetworkHashesPerSecondResponseMessage
    extends $pb.GeneratedMessage {
  factory EstimateNetworkHashesPerSecondResponseMessage({
    $fixnum.Int64? networkHashesPerSecond,
    RPCError? error,
  }) {
    final result = create();
    if (networkHashesPerSecond != null)
      result.networkHashesPerSecond = networkHashesPerSecond;
    if (error != null) result.error = error;
    return result;
  }

  EstimateNetworkHashesPerSecondResponseMessage._();

  factory EstimateNetworkHashesPerSecondResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory EstimateNetworkHashesPerSecondResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EstimateNetworkHashesPerSecondResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'networkHashesPerSecond', $pb.PbFieldType.OU6,
        protoName: 'networkHashesPerSecond', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EstimateNetworkHashesPerSecondResponseMessage clone() =>
      EstimateNetworkHashesPerSecondResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EstimateNetworkHashesPerSecondResponseMessage copyWith(
          void Function(EstimateNetworkHashesPerSecondResponseMessage)
              updates) =>
      super.copyWith((message) =>
              updates(message as EstimateNetworkHashesPerSecondResponseMessage))
          as EstimateNetworkHashesPerSecondResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EstimateNetworkHashesPerSecondResponseMessage create() =>
      EstimateNetworkHashesPerSecondResponseMessage._();
  @$core.override
  EstimateNetworkHashesPerSecondResponseMessage createEmptyInstance() =>
      create();
  static $pb.PbList<EstimateNetworkHashesPerSecondResponseMessage>
      createRepeated() =>
          $pb.PbList<EstimateNetworkHashesPerSecondResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static EstimateNetworkHashesPerSecondResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          EstimateNetworkHashesPerSecondResponseMessage>(create);
  static EstimateNetworkHashesPerSecondResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get networkHashesPerSecond => $_getI64(0);
  @$pb.TagNumber(1)
  set networkHashesPerSecond($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNetworkHashesPerSecond() => $_has(0);
  @$pb.TagNumber(1)
  void clearNetworkHashesPerSecond() => $_clearField(1);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// NotifyNewBlockTemplateRequestMessage registers this connection for
/// NewBlockTemplate notifications.
///
/// See: NewBlockTemplateNotificationMessage
class NotifyNewBlockTemplateRequestMessage extends $pb.GeneratedMessage {
  factory NotifyNewBlockTemplateRequestMessage() => create();

  NotifyNewBlockTemplateRequestMessage._();

  factory NotifyNewBlockTemplateRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyNewBlockTemplateRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyNewBlockTemplateRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyNewBlockTemplateRequestMessage clone() =>
      NotifyNewBlockTemplateRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyNewBlockTemplateRequestMessage copyWith(
          void Function(NotifyNewBlockTemplateRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NotifyNewBlockTemplateRequestMessage))
          as NotifyNewBlockTemplateRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyNewBlockTemplateRequestMessage create() =>
      NotifyNewBlockTemplateRequestMessage._();
  @$core.override
  NotifyNewBlockTemplateRequestMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyNewBlockTemplateRequestMessage> createRepeated() =>
      $pb.PbList<NotifyNewBlockTemplateRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyNewBlockTemplateRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyNewBlockTemplateRequestMessage>(create);
  static NotifyNewBlockTemplateRequestMessage? _defaultInstance;
}

class NotifyNewBlockTemplateResponseMessage extends $pb.GeneratedMessage {
  factory NotifyNewBlockTemplateResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  NotifyNewBlockTemplateResponseMessage._();

  factory NotifyNewBlockTemplateResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyNewBlockTemplateResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyNewBlockTemplateResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyNewBlockTemplateResponseMessage clone() =>
      NotifyNewBlockTemplateResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyNewBlockTemplateResponseMessage copyWith(
          void Function(NotifyNewBlockTemplateResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NotifyNewBlockTemplateResponseMessage))
          as NotifyNewBlockTemplateResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyNewBlockTemplateResponseMessage create() =>
      NotifyNewBlockTemplateResponseMessage._();
  @$core.override
  NotifyNewBlockTemplateResponseMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyNewBlockTemplateResponseMessage> createRepeated() =>
      $pb.PbList<NotifyNewBlockTemplateResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyNewBlockTemplateResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyNewBlockTemplateResponseMessage>(create);
  static NotifyNewBlockTemplateResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// NewBlockTemplateNotificationMessage is sent whenever a new updated block template is
/// available for miners.
///
/// See NotifyNewBlockTemplateRequestMessage
class NewBlockTemplateNotificationMessage extends $pb.GeneratedMessage {
  factory NewBlockTemplateNotificationMessage() => create();

  NewBlockTemplateNotificationMessage._();

  factory NewBlockTemplateNotificationMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NewBlockTemplateNotificationMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NewBlockTemplateNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NewBlockTemplateNotificationMessage clone() =>
      NewBlockTemplateNotificationMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NewBlockTemplateNotificationMessage copyWith(
          void Function(NewBlockTemplateNotificationMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NewBlockTemplateNotificationMessage))
          as NewBlockTemplateNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NewBlockTemplateNotificationMessage create() =>
      NewBlockTemplateNotificationMessage._();
  @$core.override
  NewBlockTemplateNotificationMessage createEmptyInstance() => create();
  static $pb.PbList<NewBlockTemplateNotificationMessage> createRepeated() =>
      $pb.PbList<NewBlockTemplateNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static NewBlockTemplateNotificationMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NewBlockTemplateNotificationMessage>(create);
  static NewBlockTemplateNotificationMessage? _defaultInstance;
}

class MempoolEntryByAddress extends $pb.GeneratedMessage {
  factory MempoolEntryByAddress({
    $core.String? address,
    $core.Iterable<MempoolEntry>? sending,
    $core.Iterable<MempoolEntry>? receiving,
  }) {
    final result = create();
    if (address != null) result.address = address;
    if (sending != null) result.sending.addAll(sending);
    if (receiving != null) result.receiving.addAll(receiving);
    return result;
  }

  MempoolEntryByAddress._();

  factory MempoolEntryByAddress.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MempoolEntryByAddress.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MempoolEntryByAddress',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'address')
    ..pc<MempoolEntry>(2, _omitFieldNames ? '' : 'sending', $pb.PbFieldType.PM,
        subBuilder: MempoolEntry.create)
    ..pc<MempoolEntry>(
        3, _omitFieldNames ? '' : 'receiving', $pb.PbFieldType.PM,
        subBuilder: MempoolEntry.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MempoolEntryByAddress clone() =>
      MempoolEntryByAddress()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MempoolEntryByAddress copyWith(
          void Function(MempoolEntryByAddress) updates) =>
      super.copyWith((message) => updates(message as MempoolEntryByAddress))
          as MempoolEntryByAddress;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MempoolEntryByAddress create() => MempoolEntryByAddress._();
  @$core.override
  MempoolEntryByAddress createEmptyInstance() => create();
  static $pb.PbList<MempoolEntryByAddress> createRepeated() =>
      $pb.PbList<MempoolEntryByAddress>();
  @$core.pragma('dart2js:noInline')
  static MempoolEntryByAddress getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MempoolEntryByAddress>(create);
  static MempoolEntryByAddress? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get address => $_getSZ(0);
  @$pb.TagNumber(1)
  set address($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddress() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<MempoolEntry> get sending => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<MempoolEntry> get receiving => $_getList(2);
}

class GetMempoolEntriesByAddressesRequestMessage extends $pb.GeneratedMessage {
  factory GetMempoolEntriesByAddressesRequestMessage({
    $core.Iterable<$core.String>? addresses,
    $core.bool? includeOrphanPool,
    $core.bool? filterTransactionPool,
  }) {
    final result = create();
    if (addresses != null) result.addresses.addAll(addresses);
    if (includeOrphanPool != null) result.includeOrphanPool = includeOrphanPool;
    if (filterTransactionPool != null)
      result.filterTransactionPool = filterTransactionPool;
    return result;
  }

  GetMempoolEntriesByAddressesRequestMessage._();

  factory GetMempoolEntriesByAddressesRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetMempoolEntriesByAddressesRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMempoolEntriesByAddressesRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'addresses')
    ..aOB(2, _omitFieldNames ? '' : 'includeOrphanPool',
        protoName: 'includeOrphanPool')
    ..aOB(3, _omitFieldNames ? '' : 'filterTransactionPool',
        protoName: 'filterTransactionPool')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntriesByAddressesRequestMessage clone() =>
      GetMempoolEntriesByAddressesRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntriesByAddressesRequestMessage copyWith(
          void Function(GetMempoolEntriesByAddressesRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetMempoolEntriesByAddressesRequestMessage))
          as GetMempoolEntriesByAddressesRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetMempoolEntriesByAddressesRequestMessage create() =>
      GetMempoolEntriesByAddressesRequestMessage._();
  @$core.override
  GetMempoolEntriesByAddressesRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetMempoolEntriesByAddressesRequestMessage>
      createRepeated() =>
          $pb.PbList<GetMempoolEntriesByAddressesRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetMempoolEntriesByAddressesRequestMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetMempoolEntriesByAddressesRequestMessage>(create);
  static GetMempoolEntriesByAddressesRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get addresses => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get includeOrphanPool => $_getBF(1);
  @$pb.TagNumber(2)
  set includeOrphanPool($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeOrphanPool() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeOrphanPool() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get filterTransactionPool => $_getBF(2);
  @$pb.TagNumber(3)
  set filterTransactionPool($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFilterTransactionPool() => $_has(2);
  @$pb.TagNumber(3)
  void clearFilterTransactionPool() => $_clearField(3);
}

class GetMempoolEntriesByAddressesResponseMessage extends $pb.GeneratedMessage {
  factory GetMempoolEntriesByAddressesResponseMessage({
    $core.Iterable<MempoolEntryByAddress>? entries,
    RPCError? error,
  }) {
    final result = create();
    if (entries != null) result.entries.addAll(entries);
    if (error != null) result.error = error;
    return result;
  }

  GetMempoolEntriesByAddressesResponseMessage._();

  factory GetMempoolEntriesByAddressesResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetMempoolEntriesByAddressesResponseMessage.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMempoolEntriesByAddressesResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<MempoolEntryByAddress>(
        1, _omitFieldNames ? '' : 'entries', $pb.PbFieldType.PM,
        subBuilder: MempoolEntryByAddress.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntriesByAddressesResponseMessage clone() =>
      GetMempoolEntriesByAddressesResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMempoolEntriesByAddressesResponseMessage copyWith(
          void Function(GetMempoolEntriesByAddressesResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetMempoolEntriesByAddressesResponseMessage))
          as GetMempoolEntriesByAddressesResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetMempoolEntriesByAddressesResponseMessage create() =>
      GetMempoolEntriesByAddressesResponseMessage._();
  @$core.override
  GetMempoolEntriesByAddressesResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetMempoolEntriesByAddressesResponseMessage>
      createRepeated() =>
          $pb.PbList<GetMempoolEntriesByAddressesResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetMempoolEntriesByAddressesResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetMempoolEntriesByAddressesResponseMessage>(create);
  static GetMempoolEntriesByAddressesResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<MempoolEntryByAddress> get entries => $_getList(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

class GetCoinSupplyRequestMessage extends $pb.GeneratedMessage {
  factory GetCoinSupplyRequestMessage() => create();

  GetCoinSupplyRequestMessage._();

  factory GetCoinSupplyRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCoinSupplyRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCoinSupplyRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCoinSupplyRequestMessage clone() =>
      GetCoinSupplyRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCoinSupplyRequestMessage copyWith(
          void Function(GetCoinSupplyRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetCoinSupplyRequestMessage))
          as GetCoinSupplyRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCoinSupplyRequestMessage create() =>
      GetCoinSupplyRequestMessage._();
  @$core.override
  GetCoinSupplyRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetCoinSupplyRequestMessage> createRepeated() =>
      $pb.PbList<GetCoinSupplyRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetCoinSupplyRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCoinSupplyRequestMessage>(create);
  static GetCoinSupplyRequestMessage? _defaultInstance;
}

class GetCoinSupplyResponseMessage extends $pb.GeneratedMessage {
  factory GetCoinSupplyResponseMessage({
    $fixnum.Int64? maxSompi,
    $fixnum.Int64? circulatingSompi,
    RPCError? error,
  }) {
    final result = create();
    if (maxSompi != null) result.maxSompi = maxSompi;
    if (circulatingSompi != null) result.circulatingSompi = circulatingSompi;
    if (error != null) result.error = error;
    return result;
  }

  GetCoinSupplyResponseMessage._();

  factory GetCoinSupplyResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCoinSupplyResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCoinSupplyResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'maxSompi', $pb.PbFieldType.OU6,
        protoName: 'maxSompi', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'circulatingSompi', $pb.PbFieldType.OU6,
        protoName: 'circulatingSompi', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCoinSupplyResponseMessage clone() =>
      GetCoinSupplyResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCoinSupplyResponseMessage copyWith(
          void Function(GetCoinSupplyResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetCoinSupplyResponseMessage))
          as GetCoinSupplyResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCoinSupplyResponseMessage create() =>
      GetCoinSupplyResponseMessage._();
  @$core.override
  GetCoinSupplyResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetCoinSupplyResponseMessage> createRepeated() =>
      $pb.PbList<GetCoinSupplyResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetCoinSupplyResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCoinSupplyResponseMessage>(create);
  static GetCoinSupplyResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get maxSompi => $_getI64(0);
  @$pb.TagNumber(1)
  set maxSompi($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMaxSompi() => $_has(0);
  @$pb.TagNumber(1)
  void clearMaxSompi() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get circulatingSompi => $_getI64(1);
  @$pb.TagNumber(2)
  set circulatingSompi($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCirculatingSompi() => $_has(1);
  @$pb.TagNumber(2)
  void clearCirculatingSompi() => $_clearField(2);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(2);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(2);
}

class RpcFeerateBucket extends $pb.GeneratedMessage {
  factory RpcFeerateBucket({
    $core.double? feerate,
    $core.double? estimatedSeconds,
  }) {
    final result = create();
    if (feerate != null) result.feerate = feerate;
    if (estimatedSeconds != null) result.estimatedSeconds = estimatedSeconds;
    return result;
  }

  RpcFeerateBucket._();

  factory RpcFeerateBucket.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcFeerateBucket.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcFeerateBucket',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.double>(1, _omitFieldNames ? '' : 'feerate', $pb.PbFieldType.OD)
    ..a<$core.double>(
        2, _omitFieldNames ? '' : 'estimatedSeconds', $pb.PbFieldType.OD,
        protoName: 'estimatedSeconds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcFeerateBucket clone() => RpcFeerateBucket()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcFeerateBucket copyWith(void Function(RpcFeerateBucket) updates) =>
      super.copyWith((message) => updates(message as RpcFeerateBucket))
          as RpcFeerateBucket;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcFeerateBucket create() => RpcFeerateBucket._();
  @$core.override
  RpcFeerateBucket createEmptyInstance() => create();
  static $pb.PbList<RpcFeerateBucket> createRepeated() =>
      $pb.PbList<RpcFeerateBucket>();
  @$core.pragma('dart2js:noInline')
  static RpcFeerateBucket getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcFeerateBucket>(create);
  static RpcFeerateBucket? _defaultInstance;

  /// Fee/mass of a transaction in `sompi/gram` units
  @$pb.TagNumber(1)
  $core.double get feerate => $_getN(0);
  @$pb.TagNumber(1)
  set feerate($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFeerate() => $_has(0);
  @$pb.TagNumber(1)
  void clearFeerate() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get estimatedSeconds => $_getN(1);
  @$pb.TagNumber(2)
  set estimatedSeconds($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEstimatedSeconds() => $_has(1);
  @$pb.TagNumber(2)
  void clearEstimatedSeconds() => $_clearField(2);
}

/// Data required for making fee estimates.
///
/// Feerate values represent fee/mass of a transaction in `sompi/gram` units.
/// Given a feerate value recommendation, calculate the required fee by taking
/// the transaction mass and multiplying it by feerate: `fee = feerate * mass(tx)`
class RpcFeeEstimate extends $pb.GeneratedMessage {
  factory RpcFeeEstimate({
    RpcFeerateBucket? priorityBucket,
    $core.Iterable<RpcFeerateBucket>? normalBuckets,
    $core.Iterable<RpcFeerateBucket>? lowBuckets,
  }) {
    final result = create();
    if (priorityBucket != null) result.priorityBucket = priorityBucket;
    if (normalBuckets != null) result.normalBuckets.addAll(normalBuckets);
    if (lowBuckets != null) result.lowBuckets.addAll(lowBuckets);
    return result;
  }

  RpcFeeEstimate._();

  factory RpcFeeEstimate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcFeeEstimate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcFeeEstimate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcFeerateBucket>(1, _omitFieldNames ? '' : 'priorityBucket',
        subBuilder: RpcFeerateBucket.create)
    ..pc<RpcFeerateBucket>(
        2, _omitFieldNames ? '' : 'normalBuckets', $pb.PbFieldType.PM,
        protoName: 'normalBuckets', subBuilder: RpcFeerateBucket.create)
    ..pc<RpcFeerateBucket>(
        3, _omitFieldNames ? '' : 'lowBuckets', $pb.PbFieldType.PM,
        protoName: 'lowBuckets', subBuilder: RpcFeerateBucket.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcFeeEstimate clone() => RpcFeeEstimate()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcFeeEstimate copyWith(void Function(RpcFeeEstimate) updates) =>
      super.copyWith((message) => updates(message as RpcFeeEstimate))
          as RpcFeeEstimate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcFeeEstimate create() => RpcFeeEstimate._();
  @$core.override
  RpcFeeEstimate createEmptyInstance() => create();
  static $pb.PbList<RpcFeeEstimate> createRepeated() =>
      $pb.PbList<RpcFeeEstimate>();
  @$core.pragma('dart2js:noInline')
  static RpcFeeEstimate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcFeeEstimate>(create);
  static RpcFeeEstimate? _defaultInstance;

  /// Top-priority feerate bucket. Provides an estimation of the feerate required
  /// for sub-second DAG inclusion.
  @$pb.TagNumber(1)
  RpcFeerateBucket get priorityBucket => $_getN(0);
  @$pb.TagNumber(1)
  set priorityBucket(RpcFeerateBucket value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPriorityBucket() => $_has(0);
  @$pb.TagNumber(1)
  void clearPriorityBucket() => $_clearField(1);
  @$pb.TagNumber(1)
  RpcFeerateBucket ensurePriorityBucket() => $_ensure(0);

  /// A vector of *normal* priority feerate values. The first value of this
  /// vector is guaranteed to exist and provide an estimation for sub-*minute*
  /// DAG inclusion.
  @$pb.TagNumber(2)
  $pb.PbList<RpcFeerateBucket> get normalBuckets => $_getList(1);

  /// A vector of *low* priority feerate values. The first value of this vector
  /// is guaranteed to exist and provide an estimation for sub-*hour* DAG
  /// inclusion.
  @$pb.TagNumber(3)
  $pb.PbList<RpcFeerateBucket> get lowBuckets => $_getList(2);
}

class GetFeeEstimateRequestMessage extends $pb.GeneratedMessage {
  factory GetFeeEstimateRequestMessage() => create();

  GetFeeEstimateRequestMessage._();

  factory GetFeeEstimateRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetFeeEstimateRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetFeeEstimateRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFeeEstimateRequestMessage clone() =>
      GetFeeEstimateRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFeeEstimateRequestMessage copyWith(
          void Function(GetFeeEstimateRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetFeeEstimateRequestMessage))
          as GetFeeEstimateRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetFeeEstimateRequestMessage create() =>
      GetFeeEstimateRequestMessage._();
  @$core.override
  GetFeeEstimateRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetFeeEstimateRequestMessage> createRepeated() =>
      $pb.PbList<GetFeeEstimateRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetFeeEstimateRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFeeEstimateRequestMessage>(create);
  static GetFeeEstimateRequestMessage? _defaultInstance;
}

class GetFeeEstimateResponseMessage extends $pb.GeneratedMessage {
  factory GetFeeEstimateResponseMessage({
    RpcFeeEstimate? estimate,
    RPCError? error,
  }) {
    final result = create();
    if (estimate != null) result.estimate = estimate;
    if (error != null) result.error = error;
    return result;
  }

  GetFeeEstimateResponseMessage._();

  factory GetFeeEstimateResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetFeeEstimateResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetFeeEstimateResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcFeeEstimate>(1, _omitFieldNames ? '' : 'estimate',
        subBuilder: RpcFeeEstimate.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFeeEstimateResponseMessage clone() =>
      GetFeeEstimateResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFeeEstimateResponseMessage copyWith(
          void Function(GetFeeEstimateResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetFeeEstimateResponseMessage))
          as GetFeeEstimateResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetFeeEstimateResponseMessage create() =>
      GetFeeEstimateResponseMessage._();
  @$core.override
  GetFeeEstimateResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetFeeEstimateResponseMessage> createRepeated() =>
      $pb.PbList<GetFeeEstimateResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetFeeEstimateResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFeeEstimateResponseMessage>(create);
  static GetFeeEstimateResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  RpcFeeEstimate get estimate => $_getN(0);
  @$pb.TagNumber(1)
  set estimate(RpcFeeEstimate value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEstimate() => $_has(0);
  @$pb.TagNumber(1)
  void clearEstimate() => $_clearField(1);
  @$pb.TagNumber(1)
  RpcFeeEstimate ensureEstimate() => $_ensure(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetChainUpdatesRequestMessage requests what happened on the virtual selected parent chain since startHash, with
/// everything an indexer has to store: every block exactly once, and what became of each of its transactions.
///
/// Ask with an empty startHash to begin at the pruning point, then with the hash of the last added chain block.
/// The answers are bounded, so ask again at once until isAtTip is set.
class GetChainUpdatesRequestMessage extends $pb.GeneratedMessage {
  factory GetChainUpdatesRequestMessage({
    $core.String? startHash,
    $core.int? limit,
  }) {
    final result = create();
    if (startHash != null) result.startHash = startHash;
    if (limit != null) result.limit = limit;
    return result;
  }

  GetChainUpdatesRequestMessage._();

  factory GetChainUpdatesRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetChainUpdatesRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetChainUpdatesRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'startHash', protoName: 'startHash')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetChainUpdatesRequestMessage clone() =>
      GetChainUpdatesRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetChainUpdatesRequestMessage copyWith(
          void Function(GetChainUpdatesRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetChainUpdatesRequestMessage))
          as GetChainUpdatesRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetChainUpdatesRequestMessage create() =>
      GetChainUpdatesRequestMessage._();
  @$core.override
  GetChainUpdatesRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetChainUpdatesRequestMessage> createRepeated() =>
      $pb.PbList<GetChainUpdatesRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetChainUpdatesRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetChainUpdatesRequestMessage>(create);
  static GetChainUpdatesRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get startHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set startHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStartHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartHash() => $_clearField(1);

  /// How many chain blocks to return at most. 0 is the node's default.
  @$pb.TagNumber(2)
  $core.int get limit => $_getIZ(1);
  @$pb.TagNumber(2)
  set limit($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimit() => $_clearField(2);
}

class GetChainUpdatesResponseMessage extends $pb.GeneratedMessage {
  factory GetChainUpdatesResponseMessage({
    $core.String? startHash,
    $core.bool? startHashUnknown,
    $core.Iterable<$core.String>? removedChainBlockHashes,
    $core.Iterable<ChainUpdate>? added,
    $core.bool? isAtTip,
    $core.String? pruningPointHash,
    RPCError? error,
  }) {
    final result = create();
    if (startHash != null) result.startHash = startHash;
    if (startHashUnknown != null) result.startHashUnknown = startHashUnknown;
    if (removedChainBlockHashes != null)
      result.removedChainBlockHashes.addAll(removedChainBlockHashes);
    if (added != null) result.added.addAll(added);
    if (isAtTip != null) result.isAtTip = isAtTip;
    if (pruningPointHash != null) result.pruningPointHash = pruningPointHash;
    if (error != null) result.error = error;
    return result;
  }

  GetChainUpdatesResponseMessage._();

  factory GetChainUpdatesResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetChainUpdatesResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetChainUpdatesResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'startHash', protoName: 'startHash')
    ..aOB(2, _omitFieldNames ? '' : 'startHashUnknown',
        protoName: 'startHashUnknown')
    ..pPS(3, _omitFieldNames ? '' : 'removedChainBlockHashes',
        protoName: 'removedChainBlockHashes')
    ..pc<ChainUpdate>(4, _omitFieldNames ? '' : 'added', $pb.PbFieldType.PM,
        subBuilder: ChainUpdate.create)
    ..aOB(5, _omitFieldNames ? '' : 'isAtTip', protoName: 'isAtTip')
    ..aOS(6, _omitFieldNames ? '' : 'pruningPointHash',
        protoName: 'pruningPointHash')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetChainUpdatesResponseMessage clone() =>
      GetChainUpdatesResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetChainUpdatesResponseMessage copyWith(
          void Function(GetChainUpdatesResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetChainUpdatesResponseMessage))
          as GetChainUpdatesResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetChainUpdatesResponseMessage create() =>
      GetChainUpdatesResponseMessage._();
  @$core.override
  GetChainUpdatesResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetChainUpdatesResponseMessage> createRepeated() =>
      $pb.PbList<GetChainUpdatesResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetChainUpdatesResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetChainUpdatesResponseMessage>(create);
  static GetChainUpdatesResponseMessage? _defaultInstance;

  /// The chain block the answer starts from: startHash, or the pruning point when that was empty.
  @$pb.TagNumber(1)
  $core.String get startHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set startHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStartHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartHash() => $_clearField(1);

  /// startHash is unknown to this node or was pruned. Nothing else but pruningPointHash is set then.
  @$pb.TagNumber(2)
  $core.bool get startHashUnknown => $_getBF(1);
  @$pb.TagNumber(2)
  set startHashUnknown($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartHashUnknown() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartHashUnknown() => $_clearField(2);

  /// Chain blocks that left the chain, highest first. Undo them before applying the added ones.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get removedChainBlockHashes => $_getList(2);

  /// Chain blocks that joined the chain, lowest first.
  @$pb.TagNumber(4)
  $pb.PbList<ChainUpdate> get added => $_getList(3);

  /// The last added block is virtual's selected parent, or nothing was added because startHash is.
  @$pb.TagNumber(5)
  $core.bool get isAtTip => $_getBF(4);
  @$pb.TagNumber(5)
  set isAtTip($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsAtTip() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsAtTip() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get pruningPointHash => $_getSZ(5);
  @$pb.TagNumber(6)
  set pruningPointHash($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPruningPointHash() => $_has(5);
  @$pb.TagNumber(6)
  void clearPruningPointHash() => $_clearField(6);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(6);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(6);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(6);
}

class ChainUpdate extends $pb.GeneratedMessage {
  factory ChainUpdate({
    $0.Hash? hash,
    $0.BlockHeader? header,
    $core.Iterable<ChainUpdateMergedBlock>? mergedBlocks,
  }) {
    final result = create();
    if (hash != null) result.hash = hash;
    if (header != null) result.header = header;
    if (mergedBlocks != null) result.mergedBlocks.addAll(mergedBlocks);
    return result;
  }

  ChainUpdate._();

  factory ChainUpdate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ChainUpdate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChainUpdate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<$0.Hash>(1, _omitFieldNames ? '' : 'hash', subBuilder: $0.Hash.create)
    ..aOM<$0.BlockHeader>(2, _omitFieldNames ? '' : 'header',
        subBuilder: $0.BlockHeader.create)
    ..pc<ChainUpdateMergedBlock>(
        3, _omitFieldNames ? '' : 'mergedBlocks', $pb.PbFieldType.PM,
        protoName: 'mergedBlocks', subBuilder: ChainUpdateMergedBlock.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChainUpdate clone() => ChainUpdate()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChainUpdate copyWith(void Function(ChainUpdate) updates) =>
      super.copyWith((message) => updates(message as ChainUpdate))
          as ChainUpdate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ChainUpdate create() => ChainUpdate._();
  @$core.override
  ChainUpdate createEmptyInstance() => create();
  static $pb.PbList<ChainUpdate> createRepeated() => $pb.PbList<ChainUpdate>();
  @$core.pragma('dart2js:noInline')
  static ChainUpdate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChainUpdate>(create);
  static ChainUpdate? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Hash get hash => $_getN(0);
  @$pb.TagNumber(1)
  set hash($0.Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHash() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Hash ensureHash() => $_ensure(0);

  /// The chain block's header. Its body comes with the chain block that merges it, the next one.
  @$pb.TagNumber(2)
  $0.BlockHeader get header => $_getN(1);
  @$pb.TagNumber(2)
  set header($0.BlockHeader value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHeader() => $_has(1);
  @$pb.TagNumber(2)
  void clearHeader() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.BlockHeader ensureHeader() => $_ensure(1);

  /// The blocks it merged, its selected parent first.
  @$pb.TagNumber(3)
  $pb.PbList<ChainUpdateMergedBlock> get mergedBlocks => $_getList(2);
}

class ChainUpdateMergedBlock extends $pb.GeneratedMessage {
  factory ChainUpdateMergedBlock({
    $0.Hash? hash,
    $0.BlockMessage? block,
    $core.bool? isRed,
    $0.Hash? selectedParentHash,
    $core.Iterable<$0.Hash>? mergeSetBlues,
    $core.Iterable<$0.Hash>? mergeSetReds,
    $core.Iterable<ChainUpdateTransactionAcceptance>? transactionAcceptance,
  }) {
    final result = create();
    if (hash != null) result.hash = hash;
    if (block != null) result.block = block;
    if (isRed != null) result.isRed = isRed;
    if (selectedParentHash != null)
      result.selectedParentHash = selectedParentHash;
    if (mergeSetBlues != null) result.mergeSetBlues.addAll(mergeSetBlues);
    if (mergeSetReds != null) result.mergeSetReds.addAll(mergeSetReds);
    if (transactionAcceptance != null)
      result.transactionAcceptance.addAll(transactionAcceptance);
    return result;
  }

  ChainUpdateMergedBlock._();

  factory ChainUpdateMergedBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ChainUpdateMergedBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChainUpdateMergedBlock',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<$0.Hash>(1, _omitFieldNames ? '' : 'hash', subBuilder: $0.Hash.create)
    ..aOM<$0.BlockMessage>(2, _omitFieldNames ? '' : 'block',
        subBuilder: $0.BlockMessage.create)
    ..aOB(3, _omitFieldNames ? '' : 'isRed', protoName: 'isRed')
    ..aOM<$0.Hash>(4, _omitFieldNames ? '' : 'selectedParentHash',
        protoName: 'selectedParentHash', subBuilder: $0.Hash.create)
    ..pc<$0.Hash>(5, _omitFieldNames ? '' : 'mergeSetBlues', $pb.PbFieldType.PM,
        protoName: 'mergeSetBlues', subBuilder: $0.Hash.create)
    ..pc<$0.Hash>(6, _omitFieldNames ? '' : 'mergeSetReds', $pb.PbFieldType.PM,
        protoName: 'mergeSetReds', subBuilder: $0.Hash.create)
    ..pc<ChainUpdateTransactionAcceptance>(
        7, _omitFieldNames ? '' : 'transactionAcceptance', $pb.PbFieldType.PM,
        protoName: 'transactionAcceptance',
        subBuilder: ChainUpdateTransactionAcceptance.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChainUpdateMergedBlock clone() =>
      ChainUpdateMergedBlock()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChainUpdateMergedBlock copyWith(
          void Function(ChainUpdateMergedBlock) updates) =>
      super.copyWith((message) => updates(message as ChainUpdateMergedBlock))
          as ChainUpdateMergedBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ChainUpdateMergedBlock create() => ChainUpdateMergedBlock._();
  @$core.override
  ChainUpdateMergedBlock createEmptyInstance() => create();
  static $pb.PbList<ChainUpdateMergedBlock> createRepeated() =>
      $pb.PbList<ChainUpdateMergedBlock>();
  @$core.pragma('dart2js:noInline')
  static ChainUpdateMergedBlock getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChainUpdateMergedBlock>(create);
  static ChainUpdateMergedBlock? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Hash get hash => $_getN(0);
  @$pb.TagNumber(1)
  set hash($0.Hash value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHash() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Hash ensureHash() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.BlockMessage get block => $_getN(1);
  @$pb.TagNumber(2)
  set block($0.BlockMessage value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasBlock() => $_has(1);
  @$pb.TagNumber(2)
  void clearBlock() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.BlockMessage ensureBlock() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.bool get isRed => $_getBF(2);
  @$pb.TagNumber(3)
  set isRed($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsRed() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsRed() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Hash get selectedParentHash => $_getN(3);
  @$pb.TagNumber(4)
  set selectedParentHash($0.Hash value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSelectedParentHash() => $_has(3);
  @$pb.TagNumber(4)
  void clearSelectedParentHash() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Hash ensureSelectedParentHash() => $_ensure(3);

  @$pb.TagNumber(5)
  $pb.PbList<$0.Hash> get mergeSetBlues => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<$0.Hash> get mergeSetReds => $_getList(5);

  /// One for every transaction of the block, in the block's order.
  @$pb.TagNumber(7)
  $pb.PbList<ChainUpdateTransactionAcceptance> get transactionAcceptance =>
      $_getList(6);
}

class ChainUpdateTransactionAcceptance extends $pb.GeneratedMessage {
  factory ChainUpdateTransactionAcceptance({
    $core.bool? isAccepted,
    $fixnum.Int64? fee,
    $core.Iterable<$0.UtxoEntry>? inputUtxoEntries,
  }) {
    final result = create();
    if (isAccepted != null) result.isAccepted = isAccepted;
    if (fee != null) result.fee = fee;
    if (inputUtxoEntries != null)
      result.inputUtxoEntries.addAll(inputUtxoEntries);
    return result;
  }

  ChainUpdateTransactionAcceptance._();

  factory ChainUpdateTransactionAcceptance.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ChainUpdateTransactionAcceptance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChainUpdateTransactionAcceptance',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'isAccepted', protoName: 'isAccepted')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'fee', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pc<$0.UtxoEntry>(
        3, _omitFieldNames ? '' : 'inputUtxoEntries', $pb.PbFieldType.PM,
        protoName: 'inputUtxoEntries', subBuilder: $0.UtxoEntry.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChainUpdateTransactionAcceptance clone() =>
      ChainUpdateTransactionAcceptance()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChainUpdateTransactionAcceptance copyWith(
          void Function(ChainUpdateTransactionAcceptance) updates) =>
      super.copyWith(
              (message) => updates(message as ChainUpdateTransactionAcceptance))
          as ChainUpdateTransactionAcceptance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ChainUpdateTransactionAcceptance create() =>
      ChainUpdateTransactionAcceptance._();
  @$core.override
  ChainUpdateTransactionAcceptance createEmptyInstance() => create();
  static $pb.PbList<ChainUpdateTransactionAcceptance> createRepeated() =>
      $pb.PbList<ChainUpdateTransactionAcceptance>();
  @$core.pragma('dart2js:noInline')
  static ChainUpdateTransactionAcceptance getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChainUpdateTransactionAcceptance>(
          create);
  static ChainUpdateTransactionAcceptance? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isAccepted => $_getBF(0);
  @$pb.TagNumber(1)
  set isAccepted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsAccepted() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsAccepted() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get fee => $_getI64(1);
  @$pb.TagNumber(2)
  set fee($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFee() => $_has(1);
  @$pb.TagNumber(2)
  void clearFee() => $_clearField(2);

  /// The coins an accepted transaction spent, in the order of its inputs. An entry without a scriptPublicKey is a coin
  /// the chain's UTXO set does not hold, which a chain that is known to be missing coins can accept.
  @$pb.TagNumber(3)
  $pb.PbList<$0.UtxoEntry> get inputUtxoEntries => $_getList(2);
}

/// GetPruningPointUtxosRequestMessage requests a page of the pruning point's UTXO set: the coins that exist before
/// the first chain block GetChainUpdates returns is applied. No index has to be enabled for it.
class GetPruningPointUtxosRequestMessage extends $pb.GeneratedMessage {
  factory GetPruningPointUtxosRequestMessage({
    $core.String? pruningPointHash,
    RpcOutpoint? fromOutpoint,
    $core.int? limit,
  }) {
    final result = create();
    if (pruningPointHash != null) result.pruningPointHash = pruningPointHash;
    if (fromOutpoint != null) result.fromOutpoint = fromOutpoint;
    if (limit != null) result.limit = limit;
    return result;
  }

  GetPruningPointUtxosRequestMessage._();

  factory GetPruningPointUtxosRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPruningPointUtxosRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPruningPointUtxosRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'pruningPointHash',
        protoName: 'pruningPointHash')
    ..aOM<RpcOutpoint>(2, _omitFieldNames ? '' : 'fromOutpoint',
        protoName: 'fromOutpoint', subBuilder: RpcOutpoint.create)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPruningPointUtxosRequestMessage clone() =>
      GetPruningPointUtxosRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPruningPointUtxosRequestMessage copyWith(
          void Function(GetPruningPointUtxosRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetPruningPointUtxosRequestMessage))
          as GetPruningPointUtxosRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPruningPointUtxosRequestMessage create() =>
      GetPruningPointUtxosRequestMessage._();
  @$core.override
  GetPruningPointUtxosRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetPruningPointUtxosRequestMessage> createRepeated() =>
      $pb.PbList<GetPruningPointUtxosRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetPruningPointUtxosRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPruningPointUtxosRequestMessage>(
          create);
  static GetPruningPointUtxosRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pruningPointHash => $_getSZ(0);
  @$pb.TagNumber(1)
  set pruningPointHash($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPruningPointHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearPruningPointHash() => $_clearField(1);

  /// The last outpoint of the previous page; unset for the first page.
  @$pb.TagNumber(2)
  RpcOutpoint get fromOutpoint => $_getN(1);
  @$pb.TagNumber(2)
  set fromOutpoint(RpcOutpoint value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFromOutpoint() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromOutpoint() => $_clearField(2);
  @$pb.TagNumber(2)
  RpcOutpoint ensureFromOutpoint() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.int get limit => $_getIZ(2);
  @$pb.TagNumber(3)
  set limit($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimit() => $_clearField(3);
}

class GetPruningPointUtxosResponseMessage extends $pb.GeneratedMessage {
  factory GetPruningPointUtxosResponseMessage({
    $core.Iterable<$0.OutpointAndUtxoEntryPair>? entries,
    $core.bool? pruningPointChanged,
    $core.bool? isLast,
    RPCError? error,
  }) {
    final result = create();
    if (entries != null) result.entries.addAll(entries);
    if (pruningPointChanged != null)
      result.pruningPointChanged = pruningPointChanged;
    if (isLast != null) result.isLast = isLast;
    if (error != null) result.error = error;
    return result;
  }

  GetPruningPointUtxosResponseMessage._();

  factory GetPruningPointUtxosResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPruningPointUtxosResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPruningPointUtxosResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<$0.OutpointAndUtxoEntryPair>(
        1, _omitFieldNames ? '' : 'entries', $pb.PbFieldType.PM,
        subBuilder: $0.OutpointAndUtxoEntryPair.create)
    ..aOB(2, _omitFieldNames ? '' : 'pruningPointChanged',
        protoName: 'pruningPointChanged')
    ..aOB(3, _omitFieldNames ? '' : 'isLast', protoName: 'isLast')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPruningPointUtxosResponseMessage clone() =>
      GetPruningPointUtxosResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPruningPointUtxosResponseMessage copyWith(
          void Function(GetPruningPointUtxosResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetPruningPointUtxosResponseMessage))
          as GetPruningPointUtxosResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPruningPointUtxosResponseMessage create() =>
      GetPruningPointUtxosResponseMessage._();
  @$core.override
  GetPruningPointUtxosResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetPruningPointUtxosResponseMessage> createRepeated() =>
      $pb.PbList<GetPruningPointUtxosResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetPruningPointUtxosResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetPruningPointUtxosResponseMessage>(create);
  static GetPruningPointUtxosResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.OutpointAndUtxoEntryPair> get entries => $_getList(0);

  /// The node's pruning point is another one by now, or its UTXO set is still being updated. Start over.
  @$pb.TagNumber(2)
  $core.bool get pruningPointChanged => $_getBF(1);
  @$pb.TagNumber(2)
  set pruningPointChanged($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPruningPointChanged() => $_has(1);
  @$pb.TagNumber(2)
  void clearPruningPointChanged() => $_clearField(2);

  /// This was the last page.
  @$pb.TagNumber(3)
  $core.bool get isLast => $_getBF(2);
  @$pb.TagNumber(3)
  set isLast($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsLast() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsLast() => $_clearField(3);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(3);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(3);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(3);
}

/// GetBlockRewardRequestMessage requests what a block pays its miner now, without fees, and when that changes.
class GetBlockRewardRequestMessage extends $pb.GeneratedMessage {
  factory GetBlockRewardRequestMessage() => create();

  GetBlockRewardRequestMessage._();

  factory GetBlockRewardRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockRewardRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockRewardRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockRewardRequestMessage clone() =>
      GetBlockRewardRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockRewardRequestMessage copyWith(
          void Function(GetBlockRewardRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetBlockRewardRequestMessage))
          as GetBlockRewardRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockRewardRequestMessage create() =>
      GetBlockRewardRequestMessage._();
  @$core.override
  GetBlockRewardRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockRewardRequestMessage> createRepeated() =>
      $pb.PbList<GetBlockRewardRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockRewardRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockRewardRequestMessage>(create);
  static GetBlockRewardRequestMessage? _defaultInstance;
}

class GetBlockRewardResponseMessage extends $pb.GeneratedMessage {
  factory GetBlockRewardResponseMessage({
    $fixnum.Int64? blockReward,
    $fixnum.Int64? virtualDaaScore,
    $fixnum.Int64? nextRewardDaaScore,
    $fixnum.Int64? nextBlockReward,
    $fixnum.Int64? nextRewardTimestamp,
    RPCError? error,
  }) {
    final result = create();
    if (blockReward != null) result.blockReward = blockReward;
    if (virtualDaaScore != null) result.virtualDaaScore = virtualDaaScore;
    if (nextRewardDaaScore != null)
      result.nextRewardDaaScore = nextRewardDaaScore;
    if (nextBlockReward != null) result.nextBlockReward = nextBlockReward;
    if (nextRewardTimestamp != null)
      result.nextRewardTimestamp = nextRewardTimestamp;
    if (error != null) result.error = error;
    return result;
  }

  GetBlockRewardResponseMessage._();

  factory GetBlockRewardResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlockRewardResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlockRewardResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'blockReward', $pb.PbFieldType.OU6,
        protoName: 'blockReward', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'virtualDaaScore', $pb.PbFieldType.OU6,
        protoName: 'virtualDaaScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'nextRewardDaaScore', $pb.PbFieldType.OU6,
        protoName: 'nextRewardDaaScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'nextBlockReward', $pb.PbFieldType.OU6,
        protoName: 'nextBlockReward', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(5, _omitFieldNames ? '' : 'nextRewardTimestamp',
        protoName: 'nextRewardTimestamp')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockRewardResponseMessage clone() =>
      GetBlockRewardResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlockRewardResponseMessage copyWith(
          void Function(GetBlockRewardResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetBlockRewardResponseMessage))
          as GetBlockRewardResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlockRewardResponseMessage create() =>
      GetBlockRewardResponseMessage._();
  @$core.override
  GetBlockRewardResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlockRewardResponseMessage> createRepeated() =>
      $pb.PbList<GetBlockRewardResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlockRewardResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlockRewardResponseMessage>(create);
  static GetBlockRewardResponseMessage? _defaultInstance;

  /// In sompi
  @$pb.TagNumber(1)
  $fixnum.Int64 get blockReward => $_getI64(0);
  @$pb.TagNumber(1)
  set blockReward($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBlockReward() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlockReward() => $_clearField(1);

  /// Virtual's DAA score, which decides the reward
  @$pb.TagNumber(2)
  $fixnum.Int64 get virtualDaaScore => $_getI64(1);
  @$pb.TagNumber(2)
  set virtualDaaScore($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVirtualDaaScore() => $_has(1);
  @$pb.TagNumber(2)
  void clearVirtualDaaScore() => $_clearField(2);

  /// The DAA score from which blocks pay nextBlockReward. 0 when the reward does not change any more.
  @$pb.TagNumber(3)
  $fixnum.Int64 get nextRewardDaaScore => $_getI64(2);
  @$pb.TagNumber(3)
  set nextRewardDaaScore($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNextRewardDaaScore() => $_has(2);
  @$pb.TagNumber(3)
  void clearNextRewardDaaScore() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get nextBlockReward => $_getI64(3);
  @$pb.TagNumber(4)
  set nextBlockReward($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNextBlockReward() => $_has(3);
  @$pb.TagNumber(4)
  void clearNextBlockReward() => $_clearField(4);

  /// About when that is, in milliseconds since 1970, if blocks come at the network's target rate
  @$pb.TagNumber(5)
  $fixnum.Int64 get nextRewardTimestamp => $_getI64(4);
  @$pb.TagNumber(5)
  set nextRewardTimestamp($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNextRewardTimestamp() => $_has(4);
  @$pb.TagNumber(5)
  void clearNextRewardTimestamp() => $_clearField(5);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(5);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(5);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(5);
}

/// GetLatestBlocksRequestMessage requests the blocks with the highest blue scores, highest first, whether they are
/// merged yet or not.
class GetLatestBlocksRequestMessage extends $pb.GeneratedMessage {
  factory GetLatestBlocksRequestMessage({
    $core.int? limit,
    $core.bool? includeTransactions,
  }) {
    final result = create();
    if (limit != null) result.limit = limit;
    if (includeTransactions != null)
      result.includeTransactions = includeTransactions;
    return result;
  }

  GetLatestBlocksRequestMessage._();

  factory GetLatestBlocksRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetLatestBlocksRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetLatestBlocksRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU3)
    ..aOB(2, _omitFieldNames ? '' : 'includeTransactions',
        protoName: 'includeTransactions')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetLatestBlocksRequestMessage clone() =>
      GetLatestBlocksRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetLatestBlocksRequestMessage copyWith(
          void Function(GetLatestBlocksRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetLatestBlocksRequestMessage))
          as GetLatestBlocksRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetLatestBlocksRequestMessage create() =>
      GetLatestBlocksRequestMessage._();
  @$core.override
  GetLatestBlocksRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetLatestBlocksRequestMessage> createRepeated() =>
      $pb.PbList<GetLatestBlocksRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetLatestBlocksRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetLatestBlocksRequestMessage>(create);
  static GetLatestBlocksRequestMessage? _defaultInstance;

  /// 0 is the node's default. The most is 500, or 100 with transactions.
  @$pb.TagNumber(1)
  $core.int get limit => $_getIZ(0);
  @$pb.TagNumber(1)
  set limit($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLimit() => $_has(0);
  @$pb.TagNumber(1)
  void clearLimit() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeTransactions => $_getBF(1);
  @$pb.TagNumber(2)
  set includeTransactions($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeTransactions() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeTransactions() => $_clearField(2);
}

class GetLatestBlocksResponseMessage extends $pb.GeneratedMessage {
  factory GetLatestBlocksResponseMessage({
    $core.Iterable<RpcBlock>? blocks,
    RPCError? error,
  }) {
    final result = create();
    if (blocks != null) result.blocks.addAll(blocks);
    if (error != null) result.error = error;
    return result;
  }

  GetLatestBlocksResponseMessage._();

  factory GetLatestBlocksResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetLatestBlocksResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetLatestBlocksResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<RpcBlock>(1, _omitFieldNames ? '' : 'blocks', $pb.PbFieldType.PM,
        subBuilder: RpcBlock.create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetLatestBlocksResponseMessage clone() =>
      GetLatestBlocksResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetLatestBlocksResponseMessage copyWith(
          void Function(GetLatestBlocksResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetLatestBlocksResponseMessage))
          as GetLatestBlocksResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetLatestBlocksResponseMessage create() =>
      GetLatestBlocksResponseMessage._();
  @$core.override
  GetLatestBlocksResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetLatestBlocksResponseMessage> createRepeated() =>
      $pb.PbList<GetLatestBlocksResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetLatestBlocksResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetLatestBlocksResponseMessage>(create);
  static GetLatestBlocksResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<RpcBlock> get blocks => $_getList(0);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(1);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(1);
}

/// GetBlocksByBlueScoreRequestMessage requests the blocks whose blue score is in a range, lowest first. The node only
/// has the blocks above its pruning point.
class GetBlocksByBlueScoreRequestMessage extends $pb.GeneratedMessage {
  factory GetBlocksByBlueScoreRequestMessage({
    $fixnum.Int64? fromBlueScore,
    $fixnum.Int64? toBlueScore,
    $core.bool? includeTransactions,
  }) {
    final result = create();
    if (fromBlueScore != null) result.fromBlueScore = fromBlueScore;
    if (toBlueScore != null) result.toBlueScore = toBlueScore;
    if (includeTransactions != null)
      result.includeTransactions = includeTransactions;
    return result;
  }

  GetBlocksByBlueScoreRequestMessage._();

  factory GetBlocksByBlueScoreRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlocksByBlueScoreRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlocksByBlueScoreRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'fromBlueScore', $pb.PbFieldType.OU6,
        protoName: 'fromBlueScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'toBlueScore', $pb.PbFieldType.OU6,
        protoName: 'toBlueScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'includeTransactions',
        protoName: 'includeTransactions')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlocksByBlueScoreRequestMessage clone() =>
      GetBlocksByBlueScoreRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlocksByBlueScoreRequestMessage copyWith(
          void Function(GetBlocksByBlueScoreRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetBlocksByBlueScoreRequestMessage))
          as GetBlocksByBlueScoreRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlocksByBlueScoreRequestMessage create() =>
      GetBlocksByBlueScoreRequestMessage._();
  @$core.override
  GetBlocksByBlueScoreRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlocksByBlueScoreRequestMessage> createRepeated() =>
      $pb.PbList<GetBlocksByBlueScoreRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlocksByBlueScoreRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBlocksByBlueScoreRequestMessage>(
          create);
  static GetBlocksByBlueScoreRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get fromBlueScore => $_getI64(0);
  @$pb.TagNumber(1)
  set fromBlueScore($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFromBlueScore() => $_has(0);
  @$pb.TagNumber(1)
  void clearFromBlueScore() => $_clearField(1);

  /// Included. 0 means fromBlueScore, for the blocks of one blue score.
  @$pb.TagNumber(2)
  $fixnum.Int64 get toBlueScore => $_getI64(1);
  @$pb.TagNumber(2)
  set toBlueScore($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToBlueScore() => $_has(1);
  @$pb.TagNumber(2)
  void clearToBlueScore() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get includeTransactions => $_getBF(2);
  @$pb.TagNumber(3)
  set includeTransactions($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludeTransactions() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncludeTransactions() => $_clearField(3);
}

class GetBlocksByBlueScoreResponseMessage extends $pb.GeneratedMessage {
  factory GetBlocksByBlueScoreResponseMessage({
    $core.Iterable<RpcBlock>? blocks,
    $fixnum.Int64? nextBlueScore,
    RPCError? error,
  }) {
    final result = create();
    if (blocks != null) result.blocks.addAll(blocks);
    if (nextBlueScore != null) result.nextBlueScore = nextBlueScore;
    if (error != null) result.error = error;
    return result;
  }

  GetBlocksByBlueScoreResponseMessage._();

  factory GetBlocksByBlueScoreResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBlocksByBlueScoreResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBlocksByBlueScoreResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<RpcBlock>(1, _omitFieldNames ? '' : 'blocks', $pb.PbFieldType.PM,
        subBuilder: RpcBlock.create)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'nextBlueScore', $pb.PbFieldType.OU6,
        protoName: 'nextBlueScore', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlocksByBlueScoreResponseMessage clone() =>
      GetBlocksByBlueScoreResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBlocksByBlueScoreResponseMessage copyWith(
          void Function(GetBlocksByBlueScoreResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetBlocksByBlueScoreResponseMessage))
          as GetBlocksByBlueScoreResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBlocksByBlueScoreResponseMessage create() =>
      GetBlocksByBlueScoreResponseMessage._();
  @$core.override
  GetBlocksByBlueScoreResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetBlocksByBlueScoreResponseMessage> createRepeated() =>
      $pb.PbList<GetBlocksByBlueScoreResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetBlocksByBlueScoreResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          GetBlocksByBlueScoreResponseMessage>(create);
  static GetBlocksByBlueScoreResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<RpcBlock> get blocks => $_getList(0);

  /// The answers are bounded. When this is not 0, ask again with it as fromBlueScore for the rest of the range.
  @$pb.TagNumber(2)
  $fixnum.Int64 get nextBlueScore => $_getI64(1);
  @$pb.TagNumber(2)
  set nextBlueScore($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextBlueScore() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextBlueScore() => $_clearField(2);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(2);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(2);
}

/// GetTransactionsRequestMessage requests accepted transactions, newest first: the ones with the given IDs, the ones
/// that pay or spend from the given addresses, or all of them when both are empty.
///
/// The node has no index of transactions. It walks down the virtual selected parent chain, to its pruning point at
/// most, and answers after about a second with what it has found until then. An answer can therefore be empty while
/// nextStartHash is set, which means that there is more to search.
class GetTransactionsRequestMessage extends $pb.GeneratedMessage {
  factory GetTransactionsRequestMessage({
    $core.Iterable<$core.String>? transactionIds,
    $core.Iterable<$core.String>? addresses,
    $core.String? startHash,
    $core.int? limit,
    $core.bool? excludeCoinbases,
  }) {
    final result = create();
    if (transactionIds != null) result.transactionIds.addAll(transactionIds);
    if (addresses != null) result.addresses.addAll(addresses);
    if (startHash != null) result.startHash = startHash;
    if (limit != null) result.limit = limit;
    if (excludeCoinbases != null) result.excludeCoinbases = excludeCoinbases;
    return result;
  }

  GetTransactionsRequestMessage._();

  factory GetTransactionsRequestMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTransactionsRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTransactionsRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'transactionIds',
        protoName: 'transactionIds')
    ..pPS(2, _omitFieldNames ? '' : 'addresses')
    ..aOS(3, _omitFieldNames ? '' : 'startHash', protoName: 'startHash')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU3)
    ..aOB(5, _omitFieldNames ? '' : 'excludeCoinbases',
        protoName: 'excludeCoinbases')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionsRequestMessage clone() =>
      GetTransactionsRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionsRequestMessage copyWith(
          void Function(GetTransactionsRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetTransactionsRequestMessage))
          as GetTransactionsRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTransactionsRequestMessage create() =>
      GetTransactionsRequestMessage._();
  @$core.override
  GetTransactionsRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetTransactionsRequestMessage> createRepeated() =>
      $pb.PbList<GetTransactionsRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetTransactionsRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTransactionsRequestMessage>(create);
  static GetTransactionsRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get transactionIds => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get addresses => $_getList(1);

  /// Empty to start at the tip, then the nextStartHash of the previous answer
  @$pb.TagNumber(3)
  $core.String get startHash => $_getSZ(2);
  @$pb.TagNumber(3)
  set startHash($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStartHash() => $_has(2);
  @$pb.TagNumber(3)
  void clearStartHash() => $_clearField(3);

  /// Stop after the chain block with which there are this many. 0 is the node's default, the most is 1000.
  @$pb.TagNumber(4)
  $core.int get limit => $_getIZ(3);
  @$pb.TagNumber(4)
  set limit($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLimit() => $_has(3);
  @$pb.TagNumber(4)
  void clearLimit() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get excludeCoinbases => $_getBF(4);
  @$pb.TagNumber(5)
  set excludeCoinbases($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasExcludeCoinbases() => $_has(4);
  @$pb.TagNumber(5)
  void clearExcludeCoinbases() => $_clearField(5);
}

class GetTransactionsResponseMessage extends $pb.GeneratedMessage {
  factory GetTransactionsResponseMessage({
    $core.Iterable<RpcTransactionEntry>? entries,
    $core.String? nextStartHash,
    RPCError? error,
  }) {
    final result = create();
    if (entries != null) result.entries.addAll(entries);
    if (nextStartHash != null) result.nextStartHash = nextStartHash;
    if (error != null) result.error = error;
    return result;
  }

  GetTransactionsResponseMessage._();

  factory GetTransactionsResponseMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTransactionsResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTransactionsResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<RpcTransactionEntry>(
        1, _omitFieldNames ? '' : 'entries', $pb.PbFieldType.PM,
        subBuilder: RpcTransactionEntry.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextStartHash', protoName: 'nextStartHash')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionsResponseMessage clone() =>
      GetTransactionsResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTransactionsResponseMessage copyWith(
          void Function(GetTransactionsResponseMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetTransactionsResponseMessage))
          as GetTransactionsResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTransactionsResponseMessage create() =>
      GetTransactionsResponseMessage._();
  @$core.override
  GetTransactionsResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetTransactionsResponseMessage> createRepeated() =>
      $pb.PbList<GetTransactionsResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetTransactionsResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTransactionsResponseMessage>(create);
  static GetTransactionsResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<RpcTransactionEntry> get entries => $_getList(0);

  /// The chain block to go on from. Empty when all the given IDs were found, or there is nothing left to search.
  @$pb.TagNumber(2)
  $core.String get nextStartHash => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextStartHash($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextStartHash() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextStartHash() => $_clearField(2);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(2);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(2);
}

class RpcTransactionEntry extends $pb.GeneratedMessage {
  factory RpcTransactionEntry({
    RpcTransaction? transaction,
    $core.bool? isInMempool,
    $fixnum.Int64? fee,
    $core.bool? isCoinbase,
    $core.String? acceptingBlockHash,
    $fixnum.Int64? acceptingBlockBlueScore,
    $fixnum.Int64? acceptingBlockTimestamp,
    $fixnum.Int64? confirmations,
    $core.Iterable<RpcSpentCoin>? spentCoins,
  }) {
    final result = create();
    if (transaction != null) result.transaction = transaction;
    if (isInMempool != null) result.isInMempool = isInMempool;
    if (fee != null) result.fee = fee;
    if (isCoinbase != null) result.isCoinbase = isCoinbase;
    if (acceptingBlockHash != null)
      result.acceptingBlockHash = acceptingBlockHash;
    if (acceptingBlockBlueScore != null)
      result.acceptingBlockBlueScore = acceptingBlockBlueScore;
    if (acceptingBlockTimestamp != null)
      result.acceptingBlockTimestamp = acceptingBlockTimestamp;
    if (confirmations != null) result.confirmations = confirmations;
    if (spentCoins != null) result.spentCoins.addAll(spentCoins);
    return result;
  }

  RpcTransactionEntry._();

  factory RpcTransactionEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcTransactionEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcTransactionEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcTransaction>(1, _omitFieldNames ? '' : 'transaction',
        subBuilder: RpcTransaction.create)
    ..aOB(2, _omitFieldNames ? '' : 'isInMempool', protoName: 'isInMempool')
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'fee', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(4, _omitFieldNames ? '' : 'isCoinbase', protoName: 'isCoinbase')
    ..aOS(5, _omitFieldNames ? '' : 'acceptingBlockHash',
        protoName: 'acceptingBlockHash')
    ..a<$fixnum.Int64>(6, _omitFieldNames ? '' : 'acceptingBlockBlueScore',
        $pb.PbFieldType.OU6,
        protoName: 'acceptingBlockBlueScore',
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aInt64(7, _omitFieldNames ? '' : 'acceptingBlockTimestamp',
        protoName: 'acceptingBlockTimestamp')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'confirmations', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..pc<RpcSpentCoin>(
        9, _omitFieldNames ? '' : 'spentCoins', $pb.PbFieldType.PM,
        protoName: 'spentCoins', subBuilder: RpcSpentCoin.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionEntry clone() => RpcTransactionEntry()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcTransactionEntry copyWith(void Function(RpcTransactionEntry) updates) =>
      super.copyWith((message) => updates(message as RpcTransactionEntry))
          as RpcTransactionEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcTransactionEntry create() => RpcTransactionEntry._();
  @$core.override
  RpcTransactionEntry createEmptyInstance() => create();
  static $pb.PbList<RpcTransactionEntry> createRepeated() =>
      $pb.PbList<RpcTransactionEntry>();
  @$core.pragma('dart2js:noInline')
  static RpcTransactionEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcTransactionEntry>(create);
  static RpcTransactionEntry? _defaultInstance;

  @$pb.TagNumber(1)
  RpcTransaction get transaction => $_getN(0);
  @$pb.TagNumber(1)
  set transaction(RpcTransaction value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTransaction() => $_has(0);
  @$pb.TagNumber(1)
  void clearTransaction() => $_clearField(1);
  @$pb.TagNumber(1)
  RpcTransaction ensureTransaction() => $_ensure(0);

  /// The transaction waits in the mempool. Only fee is set then of the fields below. Only looked up by ID, in the
  /// first answer; GetMempoolEntriesByAddresses returns the ones of an address.
  @$pb.TagNumber(2)
  $core.bool get isInMempool => $_getBF(1);
  @$pb.TagNumber(2)
  set isInMempool($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsInMempool() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsInMempool() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get fee => $_getI64(2);
  @$pb.TagNumber(3)
  set fee($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFee() => $_has(2);
  @$pb.TagNumber(3)
  void clearFee() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isCoinbase => $_getBF(3);
  @$pb.TagNumber(4)
  set isCoinbase($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsCoinbase() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsCoinbase() => $_clearField(4);

  /// The chain block that accepted it. The block it was in is in the transaction's verboseData.
  @$pb.TagNumber(5)
  $core.String get acceptingBlockHash => $_getSZ(4);
  @$pb.TagNumber(5)
  set acceptingBlockHash($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAcceptingBlockHash() => $_has(4);
  @$pb.TagNumber(5)
  void clearAcceptingBlockHash() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get acceptingBlockBlueScore => $_getI64(5);
  @$pb.TagNumber(6)
  set acceptingBlockBlueScore($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAcceptingBlockBlueScore() => $_has(5);
  @$pb.TagNumber(6)
  void clearAcceptingBlockBlueScore() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get acceptingBlockTimestamp => $_getI64(6);
  @$pb.TagNumber(7)
  set acceptingBlockTimestamp($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAcceptingBlockTimestamp() => $_has(6);
  @$pb.TagNumber(7)
  void clearAcceptingBlockTimestamp() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get confirmations => $_getI64(7);
  @$pb.TagNumber(8)
  set confirmations($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasConfirmations() => $_has(7);
  @$pb.TagNumber(8)
  void clearConfirmations() => $_clearField(8);

  /// The coins it spent, in the order of its inputs
  @$pb.TagNumber(9)
  $pb.PbList<RpcSpentCoin> get spentCoins => $_getList(8);
}

class RpcSpentCoin extends $pb.GeneratedMessage {
  factory RpcSpentCoin({
    RpcUtxoEntry? utxoEntry,
    $core.String? address,
  }) {
    final result = create();
    if (utxoEntry != null) result.utxoEntry = utxoEntry;
    if (address != null) result.address = address;
    return result;
  }

  RpcSpentCoin._();

  factory RpcSpentCoin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcSpentCoin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcSpentCoin',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RpcUtxoEntry>(1, _omitFieldNames ? '' : 'utxoEntry',
        protoName: 'utxoEntry', subBuilder: RpcUtxoEntry.create)
    ..aOS(2, _omitFieldNames ? '' : 'address')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcSpentCoin clone() => RpcSpentCoin()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcSpentCoin copyWith(void Function(RpcSpentCoin) updates) =>
      super.copyWith((message) => updates(message as RpcSpentCoin))
          as RpcSpentCoin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcSpentCoin create() => RpcSpentCoin._();
  @$core.override
  RpcSpentCoin createEmptyInstance() => create();
  static $pb.PbList<RpcSpentCoin> createRepeated() =>
      $pb.PbList<RpcSpentCoin>();
  @$core.pragma('dart2js:noInline')
  static RpcSpentCoin getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcSpentCoin>(create);
  static RpcSpentCoin? _defaultInstance;

  @$pb.TagNumber(1)
  RpcUtxoEntry get utxoEntry => $_getN(0);
  @$pb.TagNumber(1)
  set utxoEntry(RpcUtxoEntry value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasUtxoEntry() => $_has(0);
  @$pb.TagNumber(1)
  void clearUtxoEntry() => $_clearField(1);
  @$pb.TagNumber(1)
  RpcUtxoEntry ensureUtxoEntry() => $_ensure(0);

  /// Empty when the script has none
  @$pb.TagNumber(2)
  $core.String get address => $_getSZ(1);
  @$pb.TagNumber(2)
  set address($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAddress() => $_has(1);
  @$pb.TagNumber(2)
  void clearAddress() => $_clearField(2);
}

/// GetAddressBalancesRequestMessage requests how many coins there are at each address, highest balance first.
///
/// This call is only available when this qdag was started with `--utxoindex`. The balances are added up from the whole
/// index and then kept for a minute, so that the pages of a list belong together.
class GetAddressBalancesRequestMessage extends $pb.GeneratedMessage {
  factory GetAddressBalancesRequestMessage({
    $core.int? offset,
    $core.int? limit,
  }) {
    final result = create();
    if (offset != null) result.offset = offset;
    if (limit != null) result.limit = limit;
    return result;
  }

  GetAddressBalancesRequestMessage._();

  factory GetAddressBalancesRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetAddressBalancesRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAddressBalancesRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'offset', $pb.PbFieldType.OU3)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAddressBalancesRequestMessage clone() =>
      GetAddressBalancesRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAddressBalancesRequestMessage copyWith(
          void Function(GetAddressBalancesRequestMessage) updates) =>
      super.copyWith(
              (message) => updates(message as GetAddressBalancesRequestMessage))
          as GetAddressBalancesRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetAddressBalancesRequestMessage create() =>
      GetAddressBalancesRequestMessage._();
  @$core.override
  GetAddressBalancesRequestMessage createEmptyInstance() => create();
  static $pb.PbList<GetAddressBalancesRequestMessage> createRepeated() =>
      $pb.PbList<GetAddressBalancesRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static GetAddressBalancesRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAddressBalancesRequestMessage>(
          create);
  static GetAddressBalancesRequestMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get offset => $_getIZ(0);
  @$pb.TagNumber(1)
  set offset($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOffset() => $_has(0);
  @$pb.TagNumber(1)
  void clearOffset() => $_clearField(1);

  /// 0 is the node's default, the most is 10000.
  @$pb.TagNumber(2)
  $core.int get limit => $_getIZ(1);
  @$pb.TagNumber(2)
  set limit($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimit() => $_clearField(2);
}

class GetAddressBalancesResponseMessage extends $pb.GeneratedMessage {
  factory GetAddressBalancesResponseMessage({
    $core.Iterable<RpcAddressBalance>? entries,
    $fixnum.Int64? addressCount,
    $fixnum.Int64? circulatingSompi,
    $core.Iterable<RpcAddressTypeSummary>? types,
    $fixnum.Int64? timestamp,
    RPCError? error,
  }) {
    final result = create();
    if (entries != null) result.entries.addAll(entries);
    if (addressCount != null) result.addressCount = addressCount;
    if (circulatingSompi != null) result.circulatingSompi = circulatingSompi;
    if (types != null) result.types.addAll(types);
    if (timestamp != null) result.timestamp = timestamp;
    if (error != null) result.error = error;
    return result;
  }

  GetAddressBalancesResponseMessage._();

  factory GetAddressBalancesResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetAddressBalancesResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAddressBalancesResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..pc<RpcAddressBalance>(
        1, _omitFieldNames ? '' : 'entries', $pb.PbFieldType.PM,
        subBuilder: RpcAddressBalance.create)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'addressCount', $pb.PbFieldType.OU6,
        protoName: 'addressCount', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'circulatingSompi', $pb.PbFieldType.OU6,
        protoName: 'circulatingSompi', defaultOrMaker: $fixnum.Int64.ZERO)
    ..pc<RpcAddressTypeSummary>(
        4, _omitFieldNames ? '' : 'types', $pb.PbFieldType.PM,
        subBuilder: RpcAddressTypeSummary.create)
    ..aInt64(5, _omitFieldNames ? '' : 'timestamp')
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAddressBalancesResponseMessage clone() =>
      GetAddressBalancesResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAddressBalancesResponseMessage copyWith(
          void Function(GetAddressBalancesResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as GetAddressBalancesResponseMessage))
          as GetAddressBalancesResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetAddressBalancesResponseMessage create() =>
      GetAddressBalancesResponseMessage._();
  @$core.override
  GetAddressBalancesResponseMessage createEmptyInstance() => create();
  static $pb.PbList<GetAddressBalancesResponseMessage> createRepeated() =>
      $pb.PbList<GetAddressBalancesResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static GetAddressBalancesResponseMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAddressBalancesResponseMessage>(
          create);
  static GetAddressBalancesResponseMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<RpcAddressBalance> get entries => $_getList(0);

  /// Of all addresses together
  @$pb.TagNumber(2)
  $fixnum.Int64 get addressCount => $_getI64(1);
  @$pb.TagNumber(2)
  set addressCount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAddressCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearAddressCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get circulatingSompi => $_getI64(2);
  @$pb.TagNumber(3)
  set circulatingSompi($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCirculatingSompi() => $_has(2);
  @$pb.TagNumber(3)
  void clearCirculatingSompi() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<RpcAddressTypeSummary> get types => $_getList(3);

  /// When the balances were added up, in milliseconds since 1970. Another one than in the previous page means that the
  /// list was made again meanwhile.
  @$pb.TagNumber(5)
  $fixnum.Int64 get timestamp => $_getI64(4);
  @$pb.TagNumber(5)
  set timestamp($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTimestamp() => $_has(4);
  @$pb.TagNumber(5)
  void clearTimestamp() => $_clearField(5);

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(5);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(5);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(5);
}

class RpcAddressBalance extends $pb.GeneratedMessage {
  factory RpcAddressBalance({
    $core.String? address,
    RpcScriptPublicKey? scriptPublicKey,
    $fixnum.Int64? balance,
    $fixnum.Int64? utxoCount,
  }) {
    final result = create();
    if (address != null) result.address = address;
    if (scriptPublicKey != null) result.scriptPublicKey = scriptPublicKey;
    if (balance != null) result.balance = balance;
    if (utxoCount != null) result.utxoCount = utxoCount;
    return result;
  }

  RpcAddressBalance._();

  factory RpcAddressBalance.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcAddressBalance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcAddressBalance',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'address')
    ..aOM<RpcScriptPublicKey>(2, _omitFieldNames ? '' : 'scriptPublicKey',
        protoName: 'scriptPublicKey', subBuilder: RpcScriptPublicKey.create)
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'balance', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'utxoCount', $pb.PbFieldType.OU6,
        protoName: 'utxoCount', defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcAddressBalance clone() => RpcAddressBalance()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcAddressBalance copyWith(void Function(RpcAddressBalance) updates) =>
      super.copyWith((message) => updates(message as RpcAddressBalance))
          as RpcAddressBalance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcAddressBalance create() => RpcAddressBalance._();
  @$core.override
  RpcAddressBalance createEmptyInstance() => create();
  static $pb.PbList<RpcAddressBalance> createRepeated() =>
      $pb.PbList<RpcAddressBalance>();
  @$core.pragma('dart2js:noInline')
  static RpcAddressBalance getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcAddressBalance>(create);
  static RpcAddressBalance? _defaultInstance;

  /// Empty when the script has none
  @$pb.TagNumber(1)
  $core.String get address => $_getSZ(0);
  @$pb.TagNumber(1)
  set address($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAddress() => $_has(0);
  @$pb.TagNumber(1)
  void clearAddress() => $_clearField(1);

  @$pb.TagNumber(2)
  RpcScriptPublicKey get scriptPublicKey => $_getN(1);
  @$pb.TagNumber(2)
  set scriptPublicKey(RpcScriptPublicKey value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScriptPublicKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearScriptPublicKey() => $_clearField(2);
  @$pb.TagNumber(2)
  RpcScriptPublicKey ensureScriptPublicKey() => $_ensure(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get balance => $_getI64(2);
  @$pb.TagNumber(3)
  set balance($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBalance() => $_has(2);
  @$pb.TagNumber(3)
  void clearBalance() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get utxoCount => $_getI64(3);
  @$pb.TagNumber(4)
  set utxoCount($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUtxoCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearUtxoCount() => $_clearField(4);
}

class RpcAddressTypeSummary extends $pb.GeneratedMessage {
  factory RpcAddressTypeSummary({
    $core.String? scriptPublicKeyType,
    $fixnum.Int64? addressCount,
    $fixnum.Int64? balance,
  }) {
    final result = create();
    if (scriptPublicKeyType != null)
      result.scriptPublicKeyType = scriptPublicKeyType;
    if (addressCount != null) result.addressCount = addressCount;
    if (balance != null) result.balance = balance;
    return result;
  }

  RpcAddressTypeSummary._();

  factory RpcAddressTypeSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RpcAddressTypeSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RpcAddressTypeSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'scriptPublicKeyType',
        protoName: 'scriptPublicKeyType')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'addressCount', $pb.PbFieldType.OU6,
        protoName: 'addressCount', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'balance', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcAddressTypeSummary clone() =>
      RpcAddressTypeSummary()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RpcAddressTypeSummary copyWith(
          void Function(RpcAddressTypeSummary) updates) =>
      super.copyWith((message) => updates(message as RpcAddressTypeSummary))
          as RpcAddressTypeSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RpcAddressTypeSummary create() => RpcAddressTypeSummary._();
  @$core.override
  RpcAddressTypeSummary createEmptyInstance() => create();
  static $pb.PbList<RpcAddressTypeSummary> createRepeated() =>
      $pb.PbList<RpcAddressTypeSummary>();
  @$core.pragma('dart2js:noInline')
  static RpcAddressTypeSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RpcAddressTypeSummary>(create);
  static RpcAddressTypeSummary? _defaultInstance;

  /// The kind of script, like scriptPublicKeyType in a transaction output's verboseData
  @$pb.TagNumber(1)
  $core.String get scriptPublicKeyType => $_getSZ(0);
  @$pb.TagNumber(1)
  set scriptPublicKeyType($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScriptPublicKeyType() => $_has(0);
  @$pb.TagNumber(1)
  void clearScriptPublicKeyType() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get addressCount => $_getI64(1);
  @$pb.TagNumber(2)
  set addressCount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAddressCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearAddressCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get balance => $_getI64(2);
  @$pb.TagNumber(3)
  set balance($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBalance() => $_has(2);
  @$pb.TagNumber(3)
  void clearBalance() => $_clearField(3);
}

/// NotifyDagInfoChangedRequestMessage registers this connection for dagInfoChanged notifications.
///
/// See: DagInfoChangedNotificationMessage
class NotifyDagInfoChangedRequestMessage extends $pb.GeneratedMessage {
  factory NotifyDagInfoChangedRequestMessage() => create();

  NotifyDagInfoChangedRequestMessage._();

  factory NotifyDagInfoChangedRequestMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyDagInfoChangedRequestMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyDagInfoChangedRequestMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyDagInfoChangedRequestMessage clone() =>
      NotifyDagInfoChangedRequestMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyDagInfoChangedRequestMessage copyWith(
          void Function(NotifyDagInfoChangedRequestMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NotifyDagInfoChangedRequestMessage))
          as NotifyDagInfoChangedRequestMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyDagInfoChangedRequestMessage create() =>
      NotifyDagInfoChangedRequestMessage._();
  @$core.override
  NotifyDagInfoChangedRequestMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyDagInfoChangedRequestMessage> createRepeated() =>
      $pb.PbList<NotifyDagInfoChangedRequestMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyDagInfoChangedRequestMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotifyDagInfoChangedRequestMessage>(
          create);
  static NotifyDagInfoChangedRequestMessage? _defaultInstance;
}

class NotifyDagInfoChangedResponseMessage extends $pb.GeneratedMessage {
  factory NotifyDagInfoChangedResponseMessage({
    RPCError? error,
  }) {
    final result = create();
    if (error != null) result.error = error;
    return result;
  }

  NotifyDagInfoChangedResponseMessage._();

  factory NotifyDagInfoChangedResponseMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory NotifyDagInfoChangedResponseMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyDagInfoChangedResponseMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<RPCError>(1000, _omitFieldNames ? '' : 'error',
        subBuilder: RPCError.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyDagInfoChangedResponseMessage clone() =>
      NotifyDagInfoChangedResponseMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyDagInfoChangedResponseMessage copyWith(
          void Function(NotifyDagInfoChangedResponseMessage) updates) =>
      super.copyWith((message) =>
              updates(message as NotifyDagInfoChangedResponseMessage))
          as NotifyDagInfoChangedResponseMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NotifyDagInfoChangedResponseMessage create() =>
      NotifyDagInfoChangedResponseMessage._();
  @$core.override
  NotifyDagInfoChangedResponseMessage createEmptyInstance() => create();
  static $pb.PbList<NotifyDagInfoChangedResponseMessage> createRepeated() =>
      $pb.PbList<NotifyDagInfoChangedResponseMessage>();
  @$core.pragma('dart2js:noInline')
  static NotifyDagInfoChangedResponseMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          NotifyDagInfoChangedResponseMessage>(create);
  static NotifyDagInfoChangedResponseMessage? _defaultInstance;

  @$pb.TagNumber(1000)
  RPCError get error => $_getN(0);
  @$pb.TagNumber(1000)
  set error(RPCError value) => $_setField(1000, value);
  @$pb.TagNumber(1000)
  $core.bool hasError() => $_has(0);
  @$pb.TagNumber(1000)
  void clearError() => $_clearField(1000);
  @$pb.TagNumber(1000)
  RPCError ensureError() => $_ensure(0);
}

/// DagInfoChangedNotificationMessage is sent when virtual changed, once a second at most.
///
/// See: NotifyDagInfoChangedRequestMessage
class DagInfoChangedNotificationMessage extends $pb.GeneratedMessage {
  factory DagInfoChangedNotificationMessage({
    GetBlockDagInfoResponseMessage? dagInfo,
    $fixnum.Int64? virtualSelectedParentBlueScore,
    $core.bool? hasCirculatingSompi,
    $fixnum.Int64? circulatingSompi_4,
  }) {
    final result = create();
    if (dagInfo != null) result.dagInfo = dagInfo;
    if (virtualSelectedParentBlueScore != null)
      result.virtualSelectedParentBlueScore = virtualSelectedParentBlueScore;
    if (hasCirculatingSompi != null)
      result.hasCirculatingSompi = hasCirculatingSompi;
    if (circulatingSompi_4 != null)
      result.circulatingSompi_4 = circulatingSompi_4;
    return result;
  }

  DagInfoChangedNotificationMessage._();

  factory DagInfoChangedNotificationMessage.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DagInfoChangedNotificationMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DagInfoChangedNotificationMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'protowire'),
      createEmptyInstance: create)
    ..aOM<GetBlockDagInfoResponseMessage>(1, _omitFieldNames ? '' : 'dagInfo',
        protoName: 'dagInfo', subBuilder: GetBlockDagInfoResponseMessage.create)
    ..a<$fixnum.Int64>(
        2,
        _omitFieldNames ? '' : 'virtualSelectedParentBlueScore',
        $pb.PbFieldType.OU6,
        protoName: 'virtualSelectedParentBlueScore',
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'hasCirculatingSompi',
        protoName: 'hasCirculatingSompi')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'circulatingSompi', $pb.PbFieldType.OU6,
        protoName: 'circulatingSompi', defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DagInfoChangedNotificationMessage clone() =>
      DagInfoChangedNotificationMessage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DagInfoChangedNotificationMessage copyWith(
          void Function(DagInfoChangedNotificationMessage) updates) =>
      super.copyWith((message) =>
              updates(message as DagInfoChangedNotificationMessage))
          as DagInfoChangedNotificationMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DagInfoChangedNotificationMessage create() =>
      DagInfoChangedNotificationMessage._();
  @$core.override
  DagInfoChangedNotificationMessage createEmptyInstance() => create();
  static $pb.PbList<DagInfoChangedNotificationMessage> createRepeated() =>
      $pb.PbList<DagInfoChangedNotificationMessage>();
  @$core.pragma('dart2js:noInline')
  static DagInfoChangedNotificationMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DagInfoChangedNotificationMessage>(
          create);
  static DagInfoChangedNotificationMessage? _defaultInstance;

  /// What GetBlockDagInfo returns
  @$pb.TagNumber(1)
  GetBlockDagInfoResponseMessage get dagInfo => $_getN(0);
  @$pb.TagNumber(1)
  set dagInfo(GetBlockDagInfoResponseMessage value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDagInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearDagInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  GetBlockDagInfoResponseMessage ensureDagInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get virtualSelectedParentBlueScore => $_getI64(1);
  @$pb.TagNumber(2)
  set virtualSelectedParentBlueScore($fixnum.Int64 value) =>
      $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVirtualSelectedParentBlueScore() => $_has(1);
  @$pb.TagNumber(2)
  void clearVirtualSelectedParentBlueScore() => $_clearField(2);

  /// Whether this qdag was started with `--utxoindex` and the index is synced, so that circulatingSompi is known
  @$pb.TagNumber(3)
  $core.bool get hasCirculatingSompi => $_getBF(2);
  @$pb.TagNumber(3)
  set hasCirculatingSompi($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasCirculatingSompi() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasCirculatingSompi() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get circulatingSompi_4 => $_getI64(3);
  @$pb.TagNumber(4)
  set circulatingSompi_4($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCirculatingSompi_4() => $_has(3);
  @$pb.TagNumber(4)
  void clearCirculatingSompi_4() => $_clearField(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
