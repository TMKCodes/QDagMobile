import 'dart:typed_data';

import '../pq/mldsa.dart';

// Opcodes used by the app's scripts, from QDAG txscript/opcode.go.
const kOp0 = 0x00;
const kOpData32 = 0x20;
const kOpData33 = 0x21;
const kOpPushData1 = 0x4c;
const kOpPushData2 = 0x4d;
const kOpPushData4 = 0x4e;
const kOp1Negate = 0x4f;
const kOp1 = 0x51;
const kOp16 = 0x60;
const kOpIf = 0x63;
const kOpElse = 0x67;
const kOpEndIf = 0x68;
const kOpToAltStack = 0x6b;
const kOpFromAltStack = 0x6c;
const kOpDup = 0x76;
const kOpEqual = 0x87;
const kOpEqualVerify = 0x88;
const kOpAdd = 0x93;
const kOpGreaterThanOrEqual = 0xa2;
const kOpCheckSigMLDSA44 = 0xa6;
const kOpCheckSigMLDSA65 = 0xa7;
const kOpBlake2b = 0xaa;
const kOpCheckSigECDSA = 0xab;
const kOpCheckMultiSigECDSA = 0xa9;
const kOpCheckSig = 0xac;
const kOpCheckMultiSig = 0xae;
const kOpCheckSigMLDSA87 = 0xb2;

/// The opcode that checks a signature of [level] (txscript mldsaOpcode).
int mldsaCheckSigOp(MlDsaLevel level) => switch (level) {
      MlDsaLevel.mldsa44 => kOpCheckSigMLDSA44,
      MlDsaLevel.mldsa65 => kOpCheckSigMLDSA65,
      MlDsaLevel.mldsa87 => kOpCheckSigMLDSA87,
    };

/// The inverse of [mldsaCheckSigOp], null for any other opcode.
MlDsaLevel? mldsaLevelOfOp(int opcode) => switch (opcode) {
      kOpCheckSigMLDSA44 => MlDsaLevel.mldsa44,
      kOpCheckSigMLDSA65 => MlDsaLevel.mldsa65,
      kOpCheckSigMLDSA87 => MlDsaLevel.mldsa87,
      _ => null,
    };

/// Builds scripts with QDAG's canonical (minimal) data pushes, a port of
/// txscript/scriptbuilder.go.
class ScriptBuilder {
  // QDAG txscript.MaxScriptElementSize.
  static const maxScriptElementSize = 520;

  final _bytes = BytesBuilder(copy: false);

  ScriptBuilder addOp(int opcode) {
    _bytes.addByte(opcode);
    return this;
  }

  ScriptBuilder addOps(Iterable<int> opcodes) {
    opcodes.forEach(addOp);
    return this;
  }

  /// Pushes a non-negative integer as QDAG's AddInt64 does: OP_0 to OP_16
  /// for small values, else its minimal script number encoding.
  ScriptBuilder addInt(int value) {
    if (value < 0) {
      throw ArgumentError('Only non-negative integers are supported');
    }
    if (value == 0) {
      return addOp(kOp0);
    }
    if (value <= 16) {
      return addOp(kOp1 - 1 + value);
    }
    // Little-endian magnitude, with a zero byte appended when the top bit is
    // set, since it is the sign bit.
    final bytes = <int>[];
    for (var v = value; v > 0; v >>= 8) {
      bytes.add(v & 0xff);
    }
    if (bytes.last & 0x80 != 0) {
      bytes.add(0);
    }
    return addData(Uint8List.fromList(bytes));
  }

  /// Pushes [data] with the smallest push that holds it. Like QDAG's AddData,
  /// it refuses data larger than [maxScriptElementSize].
  ScriptBuilder addData(Uint8List data) {
    if (data.length > maxScriptElementSize) {
      throw ArgumentError(
        'Data push of ${data.length} bytes exceeds $maxScriptElementSize',
      );
    }
    return addFullData(data);
  }

  /// Pushes [data] with no size limit. QDAG uses AddFullData for the ML-DSA
  /// signature and public key, which only consensus exempts from the element
  /// size limit.
  ScriptBuilder addFullData(Uint8List data) {
    final length = data.length;
    if (length == 0 || (length == 1 && data[0] == 0)) {
      _bytes.addByte(kOp0);
      return this;
    }
    if (length == 1 && data[0] <= 16) {
      _bytes.addByte(kOp1 - 1 + data[0]);
      return this;
    }
    if (length == 1 && data[0] == 0x81) {
      _bytes.addByte(kOp1Negate);
      return this;
    }

    if (length < kOpPushData1) {
      _bytes.addByte(length);
    } else if (length <= 0xff) {
      _bytes
        ..addByte(kOpPushData1)
        ..addByte(length);
    } else if (length <= 0xffff) {
      _bytes
        ..addByte(kOpPushData2)
        ..addByte(length & 0xff)
        ..addByte(length >> 8);
    } else {
      _bytes
        ..addByte(kOpPushData4)
        ..addByte(length & 0xff)
        ..addByte((length >> 8) & 0xff)
        ..addByte((length >> 16) & 0xff)
        ..addByte((length >> 24) & 0xff);
    }
    _bytes.add(data);
    return this;
  }

  Uint8List script() => _bytes.toBytes();

  /// The number of bytes a canonical push of [length] bytes of data takes,
  /// for data that isn't a small integer.
  static int pushSize(int length) {
    if (length < kOpPushData1) return 1 + length;
    if (length <= 0xff) return 2 + length;
    if (length <= 0xffff) return 3 + length;
    return 5 + length;
  }
}
