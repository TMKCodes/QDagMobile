import 'dart:typed_data';

import 'package:quantumdag_mobile/qdag/pq/mldsa_derivation.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';

/// Signs for a wallet from its BIP39 seed through the app's own
/// signWalletInput, the function the wallet's signer runs.
class SeedSigner implements SignerBase {
  final Uint8List seed;
  final HdWalletType walletType;
  final AddressPrefix prefix;
  final _paths = <String, (int, int, AddressForm)>{};

  /// How many times a key was derived to sign inputs.
  int calls = 0;

  SeedSigner(this.seed, this.walletType, {this.prefix = AddressPrefix.qdag});

  Address address(int typeIndex, int index, AddressForm form) {
    final Address address;
    if (form.mldsaLevel case final level?) {
      final hash = mldsaPublicKeyHash(
        level,
        seed,
        typeIndex: typeIndex,
        index: index,
      );
      address = mldsaAddressFor(form, hash, prefix);
    } else {
      final publicKey = HdWallet.forSeed(
        seed,
        type: walletType,
      ).derivePublicKey(typeIndex: typeIndex, index: index);
      address = secp256k1AddressFor(form, publicKey, prefix);
    }
    _paths[address.encoded] = (typeIndex, index, form);
    return address;
  }

  /// The wallet's change address of each level, at m/1/20.
  @override
  Address? mldsaChangeAddress(MlDsaLevel level) =>
      _change[level] ??= address(1, 20, AddressForm.mldsaP2pkh(level));
  final _change = <MlDsaLevel, Address>{};

  @override
  InputSpendType? spendTypeForAddress(Address address) {
    final path = _paths[address.encoded];
    return path == null ? null : spendTypeFor(path.$3, walletType);
  }

  @override
  Future<List<InputSignature>> signInputs({
    required List<Uint8List> schnorrSighashes,
    required Address address,
  }) async {
    final (typeIndex, index, form) = _paths[address.encoded]!;
    calls++;
    return signWalletInputs(
      bip39Seed: seed,
      walletType: walletType,
      type: spendTypeFor(form, walletType),
      typeIndex: typeIndex,
      index: index,
      schnorrSighashes: schnorrSighashes,
    );
  }

  @override
  Future<bool> canSignForAddress(Address address) async =>
      _paths.containsKey(address.encoded);

  @override
  Future<Uint8List> sign(Uint8List data, Address address) =>
      throw UnimplementedError();
}
