import '../qdag/qdag.dart';
import '../qdag/transaction/txscript.dart';

class PsktOutputSummary {
  /// The address the output pays, or null for a script with no address.
  final Address? address;
  final Amount amount;

  /// Whether the output pays this wallet (change).
  final bool isOwn;

  const PsktOutputSummary({
    required this.address,
    required this.amount,
    required this.isOwn,
  });
}

/// What a partially signed transaction does and how far it is signed, for
/// cosigners to review before they sign.
class PsktSummary {
  final List<PsktOutputSummary> outputs;
  final Amount fee;

  /// The signatures every input needs, and the fewest any input has.
  final int requiredSignatures;
  final int signatures;

  /// Whether this wallet has signed each input it can.
  final bool signedByMe;

  const PsktSummary({
    required this.outputs,
    required this.fee,
    required this.requiredSignatures,
    required this.signatures,
    required this.signedByMe,
  });

  bool get fullySigned => signatures >= requiredSignatures;

  /// What leaves the wallet: every output that doesn't pay it.
  Amount get sent => Amount.raw(outputs
      .where((o) => !o.isOwn)
      .fold(BigInt.zero, (sum, o) => sum + o.amount.raw));
}

/// Summarizes [pskt] for [wallet] on its network, where this wallet is
/// cosigner [cosigner] and [isOwnAddress] tells its addresses.
PsktSummary summarizePskt(
  PartiallySignedTransaction pskt, {
  required MultiSigWalletView wallet,
  required int cosigner,
  required bool Function(String address) isOwnAddress,
}) {
  final outputs = [
    for (final output in pskt.tx.outputs)
      () {
        final address = extractScriptPublicKeyAddress(
          ScriptPublicKey(
            scriptPublicKey: output.scriptPublicKey,
            version: output.scriptVersion,
          ),
          wallet.prefix,
        );
        return PsktOutputSummary(
          address: address,
          amount: Amount.raw(output.value.toUnsignedBigInt()),
          isOwn: address != null && isOwnAddress(address.encoded),
        );
      }(),
  ];
  final inputTotal = pskt.inputs.fold<BigInt>(
      BigInt.zero, (sum, i) => sum + i.prevOutput.value.toUnsignedBigInt());
  final outputTotal =
      outputs.fold<BigInt>(BigInt.zero, (sum, o) => sum + o.amount.raw);

  var signedByMe = true;
  for (final input in pskt.inputs) {
    final String myKey;
    try {
      myKey = wallet.derivedExtendedPublicKeys(input.derivationPath)[cosigner];
    } catch (_) {
      continue;
    }
    for (final pair in input.pairs) {
      if (pair.extendedPublicKey == myKey && pair.signature == null) {
        signedByMe = false;
      }
    }
  }

  return PsktSummary(
    outputs: outputs,
    fee: Amount.raw(inputTotal - outputTotal),
    requiredSignatures: pskt.inputs.isEmpty
        ? 0
        : pskt.inputs
            .map((i) => i.minimumSignatures)
            .reduce((a, b) => a > b ? a : b),
    signatures: pskt.inputs.isEmpty
        ? 0
        : pskt.inputs
            .map((i) => i.signatureCount)
            .reduce((a, b) => a < b ? a : b),
    signedByMe: signedByMe,
  );
}
