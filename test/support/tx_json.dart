import 'package:fixnum/fixnum.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/qdag/transaction/txscript.dart';

/// Converts between the app's Transaction and tools/qdag_harness's JSON.

Transaction txFromHarnessJson(Map<String, dynamic> json) {
  final inputs = (json['inputs'] as List).cast<Map<String, dynamic>>().map((i) {
    final utxo = i['utxo'] as Map<String, dynamic>;
    final scriptPublicKey = ScriptPublicKey(
      scriptPublicKey: hexToBytes(utxo['scriptPublicKey']),
      version: utxo['version'],
    );
    return TxInput(
      address: extractScriptPublicKeyAddress(
        scriptPublicKey,
        AddressPrefix.qdag,
      )!,
      previousOutpoint: Outpoint(transactionId: i['txId'], index: i['index']),
      signatureScript: hexToBytes(i['signatureScript']),
      sequence: Int64(i['sequence']),
      sigOpCount: i['sigOpCount'],
      utxoEntry: UtxoEntry(
        amount: BigInt.from(utxo['amount']),
        scriptPublicKey: scriptPublicKey,
        blockDaaScore: BigInt.zero,
        isCoinbase: false,
      ),
    );
  }).toList();
  final outputs = (json['outputs'] as List).cast<Map<String, dynamic>>().map((
    o,
  ) {
    return TxOutput(
      value: Int64(o['amount']),
      scriptPublicKey: ScriptPublicKey(
        scriptPublicKey: hexToBytes(o['scriptPublicKey']),
        version: o['version'],
      ),
    );
  }).toList();
  return Transaction(
    version: json['version'],
    inputs: inputs,
    outputs: outputs,
    lockTime: Int64(json['lockTime']),
    subnetworkId: hexToBytes(json['subnetworkId']),
    gas: Int64(json['gas']),
    payload: hexToBytes(json['payload']),
  );
}

Map<String, dynamic> txToHarnessJson(Transaction tx) => {
  'version': tx.version,
  'inputs': [
    for (final input in tx.inputs)
      {
        'txId': input.previousOutpoint.transactionId,
        'index': input.previousOutpoint.index,
        'signatureScript': input.signatureScript.hex,
        'sequence': input.sequence.toInt(),
        'sigOpCount': input.sigOpCount,
        'utxo': {
          'amount': input.utxoEntry.amount.toInt(),
          'scriptPublicKey':
              input.utxoEntry.scriptPublicKey.scriptPublicKey.hex,
          'version': input.utxoEntry.scriptPublicKey.version,
        },
      },
  ],
  'outputs': [
    for (final output in tx.outputs)
      {
        'amount': output.value.toInt(),
        'scriptPublicKey': output.scriptPublicKey.scriptPublicKey.hex,
        'version': output.scriptPublicKey.version,
      },
  ],
  'lockTime': tx.lockTime.toInt(),
  'subnetworkId': tx.subnetworkId.hex,
  'gas': tx.gas.toInt(),
  'payload': tx.payload?.hex ?? '',
};
