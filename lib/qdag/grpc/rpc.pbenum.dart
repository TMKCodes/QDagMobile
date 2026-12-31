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

import 'package:protobuf/protobuf.dart' as $pb;

class TransactionStatus extends $pb.ProtobufEnum {
  static const TransactionStatus TRANSACTION_STATUS_UNKNOWN =
      TransactionStatus._(
          0, _omitEnumNames ? '' : 'TRANSACTION_STATUS_UNKNOWN');
  static const TransactionStatus TRANSACTION_STATUS_NOT_FOUND =
      TransactionStatus._(
          1, _omitEnumNames ? '' : 'TRANSACTION_STATUS_NOT_FOUND');
  static const TransactionStatus TRANSACTION_STATUS_PENDING =
      TransactionStatus._(
          2, _omitEnumNames ? '' : 'TRANSACTION_STATUS_PENDING');
  static const TransactionStatus TRANSACTION_STATUS_ORPHAN =
      TransactionStatus._(3, _omitEnumNames ? '' : 'TRANSACTION_STATUS_ORPHAN');
  static const TransactionStatus TRANSACTION_STATUS_ACCEPTED =
      TransactionStatus._(
          4, _omitEnumNames ? '' : 'TRANSACTION_STATUS_ACCEPTED');
  static const TransactionStatus TRANSACTION_STATUS_CONFIRMED =
      TransactionStatus._(
          5, _omitEnumNames ? '' : 'TRANSACTION_STATUS_CONFIRMED');

  /// Added at 6 rather than in its natural place beside NOT_FOUND: values 0-5 are already on the wire,
  /// and renumbering them would silently change what every existing client is told.
  static const TransactionStatus TRANSACTION_STATUS_INVALID =
      TransactionStatus._(
          6, _omitEnumNames ? '' : 'TRANSACTION_STATUS_INVALID');

  static const $core.List<TransactionStatus> values = <TransactionStatus>[
    TRANSACTION_STATUS_UNKNOWN,
    TRANSACTION_STATUS_NOT_FOUND,
    TRANSACTION_STATUS_PENDING,
    TRANSACTION_STATUS_ORPHAN,
    TRANSACTION_STATUS_ACCEPTED,
    TRANSACTION_STATUS_CONFIRMED,
    TRANSACTION_STATUS_INVALID,
  ];

  static final $core.List<TransactionStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static TransactionStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TransactionStatus._(super.value, super.name);
}

class SubmitBlockResponseMessage_RejectReason extends $pb.ProtobufEnum {
  static const SubmitBlockResponseMessage_RejectReason NONE =
      SubmitBlockResponseMessage_RejectReason._(
          0, _omitEnumNames ? '' : 'NONE');
  static const SubmitBlockResponseMessage_RejectReason BLOCK_INVALID =
      SubmitBlockResponseMessage_RejectReason._(
          1, _omitEnumNames ? '' : 'BLOCK_INVALID');
  static const SubmitBlockResponseMessage_RejectReason IS_IN_IBD =
      SubmitBlockResponseMessage_RejectReason._(
          2, _omitEnumNames ? '' : 'IS_IN_IBD');

  static const $core.List<SubmitBlockResponseMessage_RejectReason> values =
      <SubmitBlockResponseMessage_RejectReason>[
    NONE,
    BLOCK_INVALID,
    IS_IN_IBD,
  ];

  static final $core.List<SubmitBlockResponseMessage_RejectReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static SubmitBlockResponseMessage_RejectReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SubmitBlockResponseMessage_RejectReason._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
