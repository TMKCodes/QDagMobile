import 'dart:typed_data';

import '../types/address.dart';
import '../types/address_prefix.dart';
import '../multisig/multisig_scripts.dart';
import 'script_builder.dart';
import 'types.dart';

export 'script_builder.dart'
    show
        kOpBlake2b,
        kOpCheckSig,
        kOpCheckSigECDSA,
        kOpEqual,
        mldsaCheckSigOp;

// Every standard script is at ScriptPublicKey version 0
// (QDAG constants.MaxScriptPublicKeyVersion).
const kScriptPublicKeyVersion = 0;

/// `<pubkey> OP_CHECKSIG`
Uint8List payToPubKeyScript(Uint8List publicKey) {
  return (ScriptBuilder()
        ..addData(publicKey)
        ..addOp(kOpCheckSig))
      .script();
}

/// `<pubkey> OP_CHECKSIGECDSA`
Uint8List payToPubKeyScriptECDSA(Uint8List publicKey) {
  return (ScriptBuilder()
        ..addData(publicKey)
        ..addOp(kOpCheckSigECDSA))
      .script();
}

/// `OP_DUP OP_BLAKE2B <hash> OP_EQUALVERIFY <checkSigOp>`, where [checkSigOp]
/// is OP_CHECKSIG, OP_CHECKSIGECDSA or an ML-DSA one.
Uint8List payToPubKeyHashScript(Uint8List hash, int checkSigOp) {
  return (ScriptBuilder()
        ..addOp(kOpDup)
        ..addOp(kOpBlake2b)
        ..addData(hash)
        ..addOp(kOpEqualVerify)
        ..addOp(checkSigOp))
      .script();
}

/// `OP_BLAKE2B <hash> OP_EQUAL`
Uint8List payToScriptHashScript(Uint8List hash) {
  return (ScriptBuilder()
        ..addOp(kOpBlake2b)
        ..addData(hash)
        ..addOp(kOpEqual))
      .script();
}

Uint8List payToAddressScriptBytes(Address address) {
  final payload = address.scriptAddress();
  return address.map(
    publicKey: (_) => payToPubKeyScript(payload),
    pubKeyECDSA: (_) => payToPubKeyScriptECDSA(payload),
    pubKeyHash: (_) => payToPubKeyHashScript(payload, kOpCheckSig),
    pubKeyHashECDSA: (_) => payToPubKeyHashScript(payload, kOpCheckSigECDSA),
    pubKeyHashMLDSA: (address) =>
        payToPubKeyHashScript(payload, mldsaCheckSigOp(address.level)),
    scriptHash: (_) => payToScriptHashScript(payload),
    // The multisig script is the script public key itself.
    multiSig: (_) => payload,
  );
}

/// The address a standard single-key or script-hash output pays to, or null
/// for any other script (txscript.ExtractScriptPubKeyAddress).
Address? extractScriptPublicKeyAddress(
  ScriptPublicKey scriptPublicKey,
  AddressPrefix prefix,
) {
  if (scriptPublicKey.version != kScriptPublicKeyVersion) {
    return null;
  }
  final s = scriptPublicKey.scriptPublicKey;
  if (s.length == 34 && s[0] == kOpData32 && s[33] == kOpCheckSig) {
    return Address.publicKey(prefix: prefix, publicKey: s.sublist(1, 33));
  }
  if (s.length == 35 && s[0] == kOpData33 && s[34] == kOpCheckSigECDSA) {
    return Address.pubKeyECDSA(prefix: prefix, publicKey: s.sublist(1, 34));
  }
  if (s.length == 37 &&
      s[0] == kOpDup &&
      s[1] == kOpBlake2b &&
      s[2] == kOpData32 &&
      s[35] == kOpEqualVerify) {
    final hash = s.sublist(3, 35);
    if (mldsaLevelOfOp(s[36]) case final level?) {
      return Address.pubKeyHashMLDSA(prefix: prefix, level: level, hash: hash);
    }
    return switch (s[36]) {
      kOpCheckSig => Address.pubKeyHash(prefix: prefix, hash: hash),
      kOpCheckSigECDSA => Address.pubKeyHashECDSA(prefix: prefix, hash: hash),
      _ => null,
    };
  }
  if (s.length == 35 &&
      s[0] == kOpBlake2b &&
      s[1] == kOpData32 &&
      s[34] == kOpEqual) {
    return Address.scriptHash(prefix: prefix, hash: s.sublist(2, 34));
  }
  if (parseMultiSigScript(s) != null) {
    return Address.multiSig(prefix: prefix, script: Uint8List.fromList(s));
  }
  return null;
}

ScriptPublicKey payToAddressScript(Address address) {
  return ScriptPublicKey(
    scriptPublicKey: payToAddressScriptBytes(address),
    version: kScriptPublicKeyVersion,
  );
}
