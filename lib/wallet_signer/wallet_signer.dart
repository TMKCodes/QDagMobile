import 'dart:async';
import 'dart:typed_data';

import '../qdag/qdag.dart';
import '../wallet_address/multisig_address_notifier.dart';
import '../wallet_address/wallet_address_notifier.dart';
import '../wallet_auth/wallet_auth_notifier.dart';

class WalletSigner implements SignerBase {
  final WalletAddressNotifier _wallet;
  final WalletAuthNotifier _walletAuth;

  const WalletSigner(this._wallet, this._walletAuth);

  /// Personal messages are signed with the path's secp256k1 key, which an
  /// ML-DSA address does not commit to.
  @override
  Future<bool> canSignForAddress(Address address) async {
    final path = _wallet.pathOfAddress(address.encoded);
    return path != null && !path.form.isMLDSA;
  }

  @override
  Future<Uint8List> sign(Uint8List data, Address address) async {
    final path = _wallet.pathOfAddress(address.encoded);
    if (path == null) {
      throw Exception('Address not found');
    }
    if (path.form.isMLDSA) {
      throw Exception('Messages cannot be signed for ML-DSA addresses');
    }
    final signature = await _walletAuth.sign(
      data,
      typeIndex: path.type.index,
      index: path.index,
    );
    return signature;
  }

  @override
  InputSpendType? spendTypeForAddress(Address address) {
    final path = _wallet.pathOfAddress(address.encoded);
    if (path == null) {
      return null;
    }
    return spendTypeFor(path.form, _walletAuth.walletType);
  }

  @override
  Address? mldsaChangeAddress(MlDsaLevel level) =>
      _wallet.mldsaChangeAddress(level);

  @override
  Future<List<InputSignature>> signInputs({
    required List<Uint8List> schnorrSighashes,
    required Address address,
  }) async {
    final path = _wallet.pathOfAddress(address.encoded);
    if (path == null) {
      throw Exception('Address not found');
    }
    return _walletAuth.signInputs(
      schnorrSighashes: schnorrSighashes,
      type: spendTypeFor(path.form, _walletAuth.walletType),
      typeIndex: path.type.index,
      index: path.index,
    );
  }
}

/// A multisig wallet's signer. It sizes each input from the coin's path; the
/// inputs themselves are signed through a partially signed transaction,
/// cosigner by cosigner, not one signer at a time.
class MultiSigSigner implements SignerBase {
  final MultiSigAddressNotifier _wallet;

  const MultiSigSigner(this._wallet);

  @override
  Future<bool> canSignForAddress(Address address) async => false;

  @override
  Future<Uint8List> sign(Uint8List data, Address address) =>
      throw UnsupportedError('Multisig wallets cannot sign messages');

  @override
  InputSpendShape? spendTypeForAddress(Address address) {
    final coin = _wallet.coinOf(address.encoded);
    if (coin == null) return null;
    return multiSigSpendFor(_wallet.wallet.wallet, coin);
  }

  @override
  Address? mldsaChangeAddress(MlDsaLevel level) =>
      _wallet.mldsaChangeAddress(level);

  @override
  Future<List<InputSignature>> signInputs({
    required List<Uint8List> schnorrSighashes,
    required Address address,
  }) =>
      throw UnsupportedError(
          'Multisig inputs are signed through a partially signed transaction');
}
