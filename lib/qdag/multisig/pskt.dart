import 'dart:convert';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';

import '../utils.dart';

/// qdagwallet's partially signed transaction: the protobuf messages of
/// libqdagwallet serialization/protoserialization/wallet.proto, which
/// cosigners pass around as hex (joined by "_" when there are several).
///
/// Encoding follows Go's proto3 marshaling so the bytes equal qdagwallet's:
/// fields in field number order, scalar fields left out at their zero value,
/// and message fields written whenever they are set.
class PartiallySignedTransaction {
  PsktTransaction tx;
  final List<PartiallySignedInput> inputs;

  PartiallySignedTransaction({required this.tx, required this.inputs});

  /// Whether every input has at least its minimum signatures
  /// (libqdagwallet isTransactionFullySigned).
  bool get isFullySigned => inputs.every(
      (input) => input.signatureCount >= input.minimumSignatures);

  /// The transaction's id-relevant identity: two copies of one transaction
  /// signed by different cosigners share it.
  String get unsignedKey => (PartiallySignedTransaction(
        tx: tx.withoutSignatureScripts(),
        inputs: [for (final input in inputs) input.withoutSignatures()],
      )).serialize().hex;

  Uint8List serialize() {
    final w = _Writer();
    w.message(1, tx.serialize());
    for (final input in inputs) {
      w.message(2, input.serialize());
    }
    return w.bytes();
  }

  factory PartiallySignedTransaction.deserialize(Uint8List bytes) {
    PsktTransaction? tx;
    final inputs = <PartiallySignedInput>[];
    for (final field in _Reader(bytes).fields()) {
      switch (field.number) {
        case 1:
          tx = PsktTransaction.deserialize(field.bytes);
        case 2:
          inputs.add(PartiallySignedInput.deserialize(field.bytes));
      }
    }
    if (tx == null) {
      throw const FormatException('Partially signed transaction has no tx');
    }
    if (tx.inputs.length != inputs.length) {
      throw const FormatException(
          'Partially signed transaction inputs do not match its tx');
    }
    return PartiallySignedTransaction(tx: tx, inputs: inputs);
  }

  PartiallySignedTransaction copy() =>
      PartiallySignedTransaction.deserialize(serialize());
}

class PubKeySignaturePair {
  final String extendedPublicKey;
  Uint8List? signature;

  PubKeySignaturePair({required this.extendedPublicKey, this.signature});

  Uint8List serialize() => (_Writer()
        ..string(1, extendedPublicKey)
        ..bytesField(2, signature))
      .bytes();

  factory PubKeySignaturePair.deserialize(Uint8List bytes) {
    var key = '';
    Uint8List? signature;
    for (final field in _Reader(bytes).fields()) {
      switch (field.number) {
        case 1:
          key = field.string;
        case 2:
          signature = field.bytes;
      }
    }
    return PubKeySignaturePair(extendedPublicKey: key, signature: signature);
  }
}

class PsktOutput {
  final Int64 value;
  final Uint8List scriptPublicKey;
  final int scriptVersion;

  const PsktOutput({
    required this.value,
    required this.scriptPublicKey,
    this.scriptVersion = 0,
  });

  Uint8List serialize() => (_Writer()
        ..uint(1, value)
        ..message(
            2,
            (_Writer()
                  ..bytesField(1, scriptPublicKey)
                  ..uint(2, Int64(scriptVersion)))
                .bytes()))
      .bytes();

  factory PsktOutput.deserialize(Uint8List bytes) {
    var value = Int64.ZERO;
    var script = Uint8List(0);
    var version = 0;
    for (final field in _Reader(bytes).fields()) {
      switch (field.number) {
        case 1:
          value = field.varint;
        case 2:
          for (final f in _Reader(field.bytes).fields()) {
            switch (f.number) {
              case 1:
                script = f.bytes;
              case 2:
                version = f.varint.toInt();
            }
          }
      }
    }
    return PsktOutput(
        value: value, scriptPublicKey: script, scriptVersion: version);
  }
}

class PartiallySignedInput {
  final Uint8List? redeemScript;
  final PsktOutput prevOutput;
  final int minimumSignatures;
  final List<PubKeySignaturePair> pairs;
  final String derivationPath;

  PartiallySignedInput({
    this.redeemScript,
    required this.prevOutput,
    required this.minimumSignatures,
    required this.pairs,
    required this.derivationPath,
  });

  int get signatureCount => pairs.where((p) => p.signature != null).length;

  PartiallySignedInput withoutSignatures() => PartiallySignedInput(
        redeemScript: redeemScript,
        prevOutput: prevOutput,
        minimumSignatures: minimumSignatures,
        pairs: [
          for (final p in pairs)
            PubKeySignaturePair(extendedPublicKey: p.extendedPublicKey),
        ],
        derivationPath: derivationPath,
      );

  Uint8List serialize() {
    final w = _Writer()
      ..bytesField(1, redeemScript)
      ..message(2, prevOutput.serialize())
      ..uint(3, Int64(minimumSignatures));
    for (final pair in pairs) {
      w.message(4, pair.serialize());
    }
    w.string(5, derivationPath);
    return w.bytes();
  }

  factory PartiallySignedInput.deserialize(Uint8List bytes) {
    Uint8List? redeemScript;
    PsktOutput? prevOutput;
    var minimumSignatures = 0;
    final pairs = <PubKeySignaturePair>[];
    var path = '';
    for (final field in _Reader(bytes).fields()) {
      switch (field.number) {
        case 1:
          redeemScript = field.bytes;
        case 2:
          prevOutput = PsktOutput.deserialize(field.bytes);
        case 3:
          minimumSignatures = field.varint.toInt();
        case 4:
          pairs.add(PubKeySignaturePair.deserialize(field.bytes));
        case 5:
          path = field.string;
      }
    }
    if (prevOutput == null) {
      throw const FormatException('Input has no previous output');
    }
    return PartiallySignedInput(
      redeemScript: redeemScript,
      prevOutput: prevOutput,
      minimumSignatures: minimumSignatures,
      pairs: pairs,
      derivationPath: path,
    );
  }
}

class PsktInput {
  final Uint8List transactionId;
  final int index;
  Uint8List signatureScript;
  final Int64 sequence;
  int sigOpCount;

  PsktInput({
    required this.transactionId,
    required this.index,
    Uint8List? signatureScript,
    Int64? sequence,
    this.sigOpCount = 0,
  })  : signatureScript = signatureScript ?? Uint8List(0),
        sequence = sequence ?? Int64.ZERO;

  Uint8List serialize() => (_Writer()
        ..message(
            1,
            (_Writer()
                  ..message(
                      1, (_Writer()..bytesField(1, transactionId)).bytes())
                  ..uint(2, Int64(index)))
                .bytes())
        ..bytesField(2, signatureScript)
        ..uint(3, sequence)
        ..uint(4, Int64(sigOpCount)))
      .bytes();

  factory PsktInput.deserialize(Uint8List bytes) {
    var txId = Uint8List(0);
    var index = 0;
    Uint8List? script;
    var sequence = Int64.ZERO;
    var sigOpCount = 0;
    for (final field in _Reader(bytes).fields()) {
      switch (field.number) {
        case 1:
          for (final f in _Reader(field.bytes).fields()) {
            switch (f.number) {
              case 1:
                for (final g in _Reader(f.bytes).fields()) {
                  if (g.number == 1) txId = g.bytes;
                }
              case 2:
                index = f.varint.toInt();
            }
          }
        case 2:
          script = field.bytes;
        case 3:
          sequence = field.varint;
        case 4:
          sigOpCount = field.varint.toInt();
      }
    }
    if (txId.length != 32) {
      throw const FormatException('Transaction ids are 32 bytes');
    }
    return PsktInput(
      transactionId: txId,
      index: index,
      signatureScript: script,
      sequence: sequence,
      sigOpCount: sigOpCount,
    );
  }
}

class PsktTransaction {
  final int version;
  final List<PsktInput> inputs;
  final List<PsktOutput> outputs;
  final Int64 lockTime;
  final Uint8List subnetworkId;
  final Int64 gas;
  final Uint8List payload;

  PsktTransaction({
    this.version = 0,
    required this.inputs,
    required this.outputs,
    Int64? lockTime,
    required this.subnetworkId,
    Int64? gas,
    Uint8List? payload,
  })  : lockTime = lockTime ?? Int64.ZERO,
        gas = gas ?? Int64.ZERO,
        payload = payload ?? Uint8List(0);

  PsktTransaction withoutSignatureScripts() => PsktTransaction(
        version: version,
        inputs: [
          for (final input in inputs)
            PsktInput(
              transactionId: input.transactionId,
              index: input.index,
              sequence: input.sequence,
            ),
        ],
        outputs: outputs,
        lockTime: lockTime,
        subnetworkId: subnetworkId,
        gas: gas,
        payload: payload,
      );

  Uint8List serialize() {
    final w = _Writer()..uint(1, Int64(version));
    for (final input in inputs) {
      w.message(2, input.serialize());
    }
    for (final output in outputs) {
      w.message(3, output.serialize());
    }
    w
      ..uint(4, lockTime)
      ..message(5, (_Writer()..bytesField(1, subnetworkId)).bytes())
      ..uint(6, gas)
      ..bytesField(8, payload);
    return w.bytes();
  }

  factory PsktTransaction.deserialize(Uint8List bytes) {
    var version = 0;
    final inputs = <PsktInput>[];
    final outputs = <PsktOutput>[];
    var lockTime = Int64.ZERO;
    var subnetworkId = Uint8List(20);
    var gas = Int64.ZERO;
    var payload = Uint8List(0);
    for (final field in _Reader(bytes).fields()) {
      switch (field.number) {
        case 1:
          version = field.varint.toInt();
        case 2:
          inputs.add(PsktInput.deserialize(field.bytes));
        case 3:
          outputs.add(PsktOutput.deserialize(field.bytes));
        case 4:
          lockTime = field.varint;
        case 5:
          for (final f in _Reader(field.bytes).fields()) {
            if (f.number == 1) subnetworkId = f.bytes;
          }
        case 6:
          gas = field.varint;
        case 8:
          payload = field.bytes;
      }
    }
    return PsktTransaction(
      version: version,
      inputs: inputs,
      outputs: outputs,
      lockTime: lockTime,
      subnetworkId: subnetworkId,
      gas: gas,
      payload: payload,
    );
  }
}

/// Joins partially signed transactions the way qdagwallet prints them: hex,
/// separated by "_".
String encodePsktsToHex(List<PartiallySignedTransaction> pskts) =>
    pskts.map((p) => p.serialize().hex).join('_');

/// Parses qdagwallet's hex form of one or more partially signed transactions.
/// Whitespace, which copying through messengers adds, is ignored.
List<PartiallySignedTransaction> decodePsktsFromHex(String text) {
  final cleaned = text.replaceAll(RegExp(r'\s'), '');
  if (cleaned.isEmpty) {
    throw const FormatException('No transaction');
  }
  return [
    for (final part in cleaned.split('_'))
      PartiallySignedTransaction.deserialize(hexToBytes(part)),
  ];
}

// --- Protobuf wire format ---

class _Writer {
  final _b = BytesBuilder(copy: false);

  void _varint(Int64 value) {
    var v = value;
    while (true) {
      final byte = (v & 0x7f).toInt();
      v = v.shiftRightUnsigned(7);
      if (v.isZero) {
        _b.addByte(byte);
        return;
      }
      _b.addByte(byte | 0x80);
    }
  }

  void _tag(int number, int wireType) =>
      _varint(Int64((number << 3) | wireType));

  void uint(int number, Int64 value) {
    if (value.isZero) return;
    _tag(number, 0);
    _varint(value);
  }

  void _lengthDelimited(int number, List<int> data) {
    _tag(number, 2);
    _varint(Int64(data.length));
    _b.add(data);
  }

  /// A proto3 bytes field; empty and absent values are both left out.
  void bytesField(int number, Uint8List? data) {
    if (data == null || data.isEmpty) return;
    _lengthDelimited(number, data);
  }

  void string(int number, String value) {
    if (value.isEmpty) return;
    _lengthDelimited(number, stringToBytesUtf8(value));
  }

  /// A set message field, written even when empty.
  void message(int number, Uint8List encoded) =>
      _lengthDelimited(number, encoded);

  Uint8List bytes() => _b.toBytes();
}

class _Field {
  final int number;
  final Int64? _varint;
  final Uint8List? _bytes;

  _Field(this.number, this._varint, this._bytes);

  Int64 get varint =>
      _varint ?? (throw const FormatException('Expected a varint field'));
  Uint8List get bytes =>
      _bytes ?? (throw const FormatException('Expected a bytes field'));
  String get string => utf8.decode(bytes);
}

class _Reader {
  final Uint8List _data;
  var _pos = 0;

  _Reader(this._data);

  Int64 _readVarint() {
    var result = Int64.ZERO;
    var shift = 0;
    while (true) {
      if (_pos >= _data.length || shift > 63) {
        throw const FormatException('Truncated varint');
      }
      final byte = _data[_pos++];
      result |= Int64(byte & 0x7f) << shift;
      if (byte & 0x80 == 0) return result;
      shift += 7;
    }
  }

  Iterable<_Field> fields() sync* {
    while (_pos < _data.length) {
      final tag = _readVarint().toInt();
      final number = tag >> 3;
      switch (tag & 7) {
        case 0:
          yield _Field(number, _readVarint(), null);
        case 1:
          _skip(8);
        case 2:
          final length = _readVarint().toInt();
          if (length < 0 || _pos + length > _data.length) {
            throw const FormatException('Truncated field');
          }
          final value = Uint8List.sublistView(_data, _pos, _pos + length);
          _pos += length;
          yield _Field(number, null, Uint8List.fromList(value));
        case 5:
          _skip(4);
        default:
          throw const FormatException('Unsupported wire type');
      }
    }
  }

  void _skip(int n) {
    if (_pos + n > _data.length) throw const FormatException('Truncated');
    _pos += n;
  }
}
