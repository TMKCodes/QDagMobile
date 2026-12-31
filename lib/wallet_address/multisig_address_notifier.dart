import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import '../qdag/qdag.dart';
import 'wallet_address.dart';
import 'wallet_address_notifier.dart';

/// The addresses of a multisig wallet.
///
/// This cosigner's own address space - its direct multisig addresses, and the
/// ML-DSA multisig addresses all cosigners share - works like a single-sig
/// wallet's. Every other cosigner hands out addresses from its own space
/// (qdagwallet's m/<cosigner>/<keychain>/<index>), and coins there are the
/// wallet's too, so they are watched as well: up to this wallet's own range,
/// or 30 past the last one each cosigner is seen to use, as qdagwallet scans
/// every cosigner's addresses.
class MultiSigAddressNotifier extends WalletAddressNotifier {
  final MultiSigWalletView wallet;

  /// This wallet's cosigner index.
  final int cosigner;

  static const _gap = 30;

  // Each other cosigner's last used index, per key chain.
  final Map<int, List<int>> _foreignLastUsed;
  final Future<void> Function(Map<int, List<int>> lastUsed)? saveForeignLastUsed;

  // Other cosigners' watched addresses, by encoded address.
  final _foreign = <String, ({int cosigner, AddressType type, int index})>{};
  // How far each (cosigner, key chain) is watched.
  final _foreignWatched = <(int, AddressType), int>{};

  MultiSigAddressNotifier({
    required super.addressBox,
    required super.addressGenerator,
    required super.addressNameCallback,
    required this.wallet,
    required this.cosigner,
    super.forms,
    super.receiveForm,
    super.addressForms,
    super.saveAddressForms,
    Map<int, List<int>> foreignLastUsed = const {},
    this.saveForeignLastUsed,
  }) : _foreignLastUsed = {
          for (final e in foreignLastUsed.entries) e.key: List.of(e.value),
        } {
    _watchForeign();
  }

  int _lastUsed(int c, AddressType type) =>
      _foreignLastUsed[c]?[type.index] ?? -1;

  int _ownLastUsed(AddressType type) => switch (type) {
        AddressType.receive => lastUsedReceiveIndex,
        AddressType.change => lastUsedChangeIndex,
      };

  /// Extends the watched range of every other cosigner; returns whether any
  /// address was added.
  bool _watchForeign() {
    var added = false;
    for (var c = 0; c < wallet.sortedExtendedPublicKeys.length; c++) {
      if (c == cosigner) continue;
      for (final type in AddressType.values) {
        final end = [_ownLastUsed(type), _lastUsed(c, type)]
                .reduce((a, b) => a > b ? a : b) +
            1 +
            _gap;
        final start = _foreignWatched[(c, type)] ?? 0;
        for (var index = start; index < end; index++) {
          final address = wallet.addressAt(
              cosigner: c, keychain: type.index, index: index);
          _foreign[address.encoded] = (cosigner: c, type: type, index: index);
          added = true;
        }
        if (end > start) _foreignWatched[(c, type)] = end;
      }
    }
    return added;
  }

  bool isForeignAddress(String address) => _foreign.containsKey(address);

  @override
  IList<String> get allAddresses {
    _watchForeign();
    return super.allAddresses.addAll(_foreign.keys);
  }

  Iterable<String> get _usedForeign => _foreign.entries
      .where((e) => e.value.index <= _lastUsed(e.value.cosigner, e.value.type))
      .map((e) => e.key);

  @override
  IList<String> get activeAddresses =>
      super.activeAddresses.addAll(_usedForeign);

  @override
  IList<String> get historyAddresses =>
      super.historyAddresses.addAll(_usedForeign);

  @override
  WalletAddressPath? pathOfAddress(String address) {
    if (_foreign[address] case final foreign?) {
      return (
        type: foreign.type,
        index: foreign.index,
        form: AddressForm.multisig,
      );
    }
    return super.pathOfAddress(address);
  }

  /// Another cosigner's address is not one of this wallet's own, so it has no
  /// name or used flag here.
  @override
  WalletAddress? getAddress(String address) =>
      _foreign.containsKey(address) ? null : super.getAddress(address);

  /// Where a coin at [address] sits: its key path below each cosigner's key,
  /// and for ML-DSA multisig its redeem script.
  MultiSigCoin? coinOf(String address) {
    if (_foreign[address] case final foreign?) {
      return MultiSigCoin(
        derivationPath: multiSigDerivationPath(
          cosigner: foreign.cosigner,
          keychain: foreign.type.index,
          index: foreign.index,
        ),
      );
    }
    final path = super.pathOfAddress(address);
    if (path == null) return null;
    if (path.form.isMLDSAMultiSig) {
      final redeemScript = wallet.mldsaRedeemScriptAt(path.form.mldsaLevel!,
          keychain: path.type.index, index: path.index);
      if (redeemScript == null) return null;
      return MultiSigCoin(
        derivationPath: mldsaMultiSigDerivationPath(
            keychain: path.type.index, index: path.index),
        redeemScript: redeemScript,
      );
    }
    return MultiSigCoin(
      derivationPath: multiSigDerivationPath(
        cosigner: cosigner,
        keychain: path.type.index,
        index: path.index,
      ),
    );
  }

  @override
  Future<void> markUsed(Iterable<String> addresses) async {
    var foreignChanged = false;
    for (final address in addresses) {
      final foreign = _foreign[address];
      if (foreign == null) continue;
      if (foreign.index > _lastUsed(foreign.cosigner, foreign.type)) {
        final lastUsed = _foreignLastUsed.putIfAbsent(
            foreign.cosigner, () => List.filled(AddressType.values.length, -1));
        lastUsed[foreign.type.index] = foreign.index;
        foreignChanged = true;
      }
    }
    if (foreignChanged) {
      _watchForeign();
      await saveForeignLastUsed?.call({
        for (final e in _foreignLastUsed.entries) e.key: List.of(e.value),
      });
    }
    final own = addresses.where((address) => !_foreign.containsKey(address));
    if (own.isEmpty) {
      if (foreignChanged) notifyListeners();
      return;
    }
    await super.markUsed(own);
  }
}
