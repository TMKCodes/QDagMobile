import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import '../database/boxes.dart';
import '../qdag/qdag.dart';
import '../util/safe_change_notifier.dart';
import 'address_forms.dart';
import 'wallet_address.dart';
import 'wallet_address_aware.dart';
import 'wallet_address_manager.dart';

/// The wallet's addresses.
///
/// Every derivation path is stored once, as its canonical P2PK address. The
/// path's other forms - P2PKH and P2SH of the same secp256k1 key, and
/// P2PKH and P2SH of the path's key of each ML-DSA level - are derived from it
/// ([forms]), and all of them are tracked for balances and UTXOs, as
/// qdagwallet scans every form of every index. Each path is shown in the form
/// the user created it in, or else the form it was first used in; paths with
/// neither are handed out in [receiveForm].
class WalletAddressNotifier extends SafeChangeNotifier
    implements WalletAddressAware {
  late final WalletAddressManager _receive;
  late final WalletAddressManager _change;

  final TypedBox<WalletAddress> _walletAddressBox;
  final HdAddressGenerator addressGenerator;
  final AddressNameCallback addressNameCallback;
  final AddressFormResolver forms;

  /// The form new receive and change addresses are handed out in.
  final AddressForm receiveForm;

  // The form of each path, by WalletAddress.key, and where to keep it.
  final Map<String, AddressForm> _pathForms;
  final Future<void> Function(Map<String, AddressForm> forms)? saveAddressForms;

  // Every tracked form address, by encoded address.
  final _pathByAddress = <String, WalletAddressPath>{};
  // The derived form addresses of each path, keyed by its canonical address.
  final _formCache = <String, Map<AddressForm, Address>>{};

  late final defaultReceiveAddress = WalletAddress(
    index: 0,
    type: AddressType.receive,
    name: addressNameCallback(AddressType.receive, 0),
    address: addressGenerator.mainAddress,
    used: false,
  );

  WalletAddressManager _manager(AddressType type) => switch (type) {
        AddressType.receive => _receive,
        AddressType.change => _change,
      };

  /// [address] in [form], or null when the wallet lacks that form at its path.
  WalletAddress? inForm(WalletAddress address, AddressForm form) {
    final canonical = _canonical(address);
    final formAddress = _formsOfPath(canonical)[form];
    return formAddress == null
        ? null
        : canonical.copyWith(address: formAddress);
  }

  Map<AddressForm, Address> _formsOfPath(WalletAddress canonical) =>
      _formCache.putIfAbsent(
        canonical.encoded,
        () => forms.addressesFor(
          canonical.address,
          typeIndex: canonical.type.index,
          index: canonical.index,
        ),
      );

  /// [address] in its path's form, else the wallet's receive form, falling
  /// back to P2PK.
  WalletAddress _display(WalletAddress address) {
    final pathForm = _pathForms[address.key];
    return (pathForm == null ? null : inForm(address, pathForm)) ??
        inForm(address, receiveForm) ??
        _canonical(address);
  }

  /// The unused [next] address of a key chain in the form to give it out in:
  /// its path's form, else the wallet's receive form.
  ///
  /// The path has no ML-DSA key yet when the key pools could not grow since
  /// the last unlock, or a cosigner's imported keys ran out. The last address
  /// that has one is then given out again, since a secp256k1 address is only
  /// for users who picked one.
  WalletAddress _handOut(WalletAddress next) {
    final wanted = _pathForms[next.key] ?? receiveForm;
    if (!wanted.isMLDSA) return _display(next);
    return _latestIn(next, [wanted]) ??
        _latestIn(next, forms.forms.where((form) => form.isMLDSA)) ??
        _display(next);
  }

  /// [next], or else the closest address before it on its key chain, in the
  /// first of [wanted] it has; null when none of them has any.
  WalletAddress? _latestIn(WalletAddress next, Iterable<AddressForm> wanted) {
    for (var index = next.index; index >= 0; index--) {
      final address = index == next.index
          ? next
          : _manager(next.type).addressAtIndex(index);
      if (address == null) continue;
      for (final form in wanted) {
        if (inForm(address, form) case final found?) return found;
      }
    }
    return null;
  }

  /// The form [address] is in.
  AddressForm formOf(WalletAddress address) =>
      pathOfAddress(address.encoded)?.form ?? AddressForm.p2pk;

  Future<void> _setPathForm(String key, AddressForm form) async {
    if (_pathForms[key] == form) {
      return;
    }
    _pathForms[key] = form;
    await saveAddressForms?.call(Map.of(_pathForms));
  }

  /// Every form of [address]'s path the wallet has.
  List<WalletAddress> allForms(WalletAddress address) => [
        for (final form in forms.forms)
          if (inForm(address, form) case final formAddress?) formAddress,
      ];

  WalletAddress _canonical(WalletAddress address) {
    final stored = _manager(address.type).addressAtIndex(address.index);
    if (stored != null) {
      return stored.copyWith(name: address.name, used: address.used);
    }
    // Not tracked yet: only a canonical address can come from outside.
    return address;
  }

  WalletAddress get receiveAddress => _handOut(
        _receive.nextUnusedAddress ??
            _receive.lastUsedAddress ??
            defaultReceiveAddress,
      );
  WalletAddress get selected => receiveAddress;

  WalletAddress? getReceiveAddressWithIndex(int index) =>
      _receive.addressAtIndex(index);
  WalletAddress? getChangeAddressWithIndex(int index) =>
      _change.addressAtIndex(index);

  IList<WalletAddress> get receiveAddresses {
    final active = _receive.activeAddresses.map(_display).toIList();
    final next = receiveAddress;
    return active.any((address) => address.index == next.index)
        ? active
        : active.add(next);
  }

  IList<WalletAddress> get changeAddresses =>
      _change.activeAddresses.map(_display).toIList();

  int get lastUsedReceiveIndex => _receive.lastUsedIndex;
  int get lastUsedChangeIndex => _change.lastUsedIndex;

  Iterable<String> _formsOf(Iterable<WalletAddress> addresses) =>
      addresses.expand(allForms).map((address) => address.encoded);

  /// Every form of every tracked path.
  IList<String> get allAddresses {
    final canonical = [
      ..._receive.allWalletAddresses,
      ..._change.allWalletAddresses,
    ];
    if (canonical.isEmpty) {
      return IList(_formsOf([defaultReceiveAddress]));
    }
    return IList(_formsOf(canonical));
  }

  /// Every form of every used path.
  IList<String> get activeAddresses => IList(
        _formsOf(_receive.activeAddresses.followedBy(_change.activeAddresses)),
      );

  /// The addresses to sync history for when the wallet opens: every form of
  /// the used paths, and the other tracked paths in P2PK and the receive
  /// form. It keeps the one-request-per-address sync near its old size; a
  /// balance change on any other form fetches that address's history.
  IList<String> get historyAddresses {
    final unused = [
      ..._receive.allWalletAddresses,
      ..._change.allWalletAddresses,
    ].where((address) => !address.used);
    return IList({
      ...activeAddresses,
      for (final address in unused) ...[
        address.encoded,
        _display(address).encoded,
      ],
    });
  }

  /// The next unused change address, in [form] when given, otherwise in the
  /// wallet's receive form.
  Future<WalletAddress> nextChangeAddressIn([AddressForm? form]) async {
    final index = _change.nextUnusedIndex;

    final walletAddress = await _getWalletAddress(
      index: index,
      type: AddressType.change,
    );
    if (form != null) {
      return inForm(walletAddress, form) ?? _handOut(walletAddress);
    }
    return _handOut(walletAddress);
  }

  Future<WalletAddress> get nextChangeAddress => nextChangeAddressIn();

  /// The next change address of [level], in P2PKH form, or multisig P2SH for a
  /// multisig wallet. It is an earlier one when the wallet has no key of the
  /// level there, and null when it has none at all.
  Address? mldsaChangeAddress(MlDsaLevel level) {
    final next = _change.nextUnusedAddress;
    if (next == null) return null;
    return _latestIn(next, [
      AddressForm.mldsaP2pkh(level),
      AddressForm.mldsaMultisig(level),
    ])?.address;
  }

  Future<WalletAddress> _getWalletAddress({
    required int index,
    required AddressType type,
  }) async {
    final cached = _manager(type).addressAtIndex(index);
    if (cached != null) {
      return cached;
    }

    final address = await addressGenerator.addressAtIndex(
      typeIndex: type.index,
      index: index,
    );
    final walletAddress = WalletAddress(
      index: index,
      type: type,
      address: address,
      name: addressNameCallback(type, index),
      used: false,
    );
    return walletAddress;
  }

  WalletAddressNotifier({
    required TypedBox<WalletAddress> addressBox,
    required this.addressGenerator,
    required this.addressNameCallback,
    this.forms = AddressFormResolver.p2pkOnly,
    this.receiveForm = AddressForm.p2pk,
    Map<String, AddressForm> addressForms = const {},
    this.saveAddressForms,
  })  : _walletAddressBox = addressBox,
        _pathForms = Map.of(addressForms) {
    final addresses = _walletAddressBox.getAll();
    final bufferSize = 30;

    _receive = WalletAddressManager(
      type: AddressType.receive,
      bufferSize: bufferSize,
      addresses: addresses.values,
    );
    if (!_receive.containsAddress(defaultReceiveAddress.encoded)) {
      _receive.updateAddress(defaultReceiveAddress);
    }

    _change = WalletAddressManager(
      type: AddressType.change,
      bufferSize: bufferSize,
      addresses: addresses.values,
    );

    _receive.allWalletAddresses.forEach(_indexForms);
    _change.allWalletAddresses.forEach(_indexForms);

    fillMissingAddresses();
  }

  void _indexForms(WalletAddress canonical) {
    for (final MapEntry(key: form, value: address)
        in _formsOfPath(canonical).entries) {
      _pathByAddress[address.encoded] =
          (type: canonical.type, index: canonical.index, form: form);
    }
  }

  bool containsAddress(String address) => pathOfAddress(address) != null;

  bool containsReceiveAddress(String address) =>
      pathOfAddress(address)?.type == AddressType.receive;

  bool containsChangeAddress(String address) =>
      pathOfAddress(address)?.type == AddressType.change;

  int? indexOfReceiveAddress(String address) {
    final path = pathOfAddress(address);
    return path?.type == AddressType.receive ? path!.index : null;
  }

  int? indexOfChangeAddress(String address) {
    final path = pathOfAddress(address);
    return path?.type == AddressType.change ? path!.index : null;
  }

  /// The derivation path and form of one of the wallet's addresses.
  WalletAddressPath? pathOfAddress(String address) {
    if (_pathByAddress[address] case final path?) {
      return path;
    }
    if (_receive.indexOfAddress(address) case final index?) {
      return (type: AddressType.receive, index: index, form: AddressForm.p2pk);
    }
    if (_change.indexOfAddress(address) case final index?) {
      return (type: AddressType.change, index: index, form: AddressForm.p2pk);
    }
    return null;
  }

  bool isMLDSAAddress(String address) =>
      pathOfAddress(address)?.form.isMLDSA ?? false;

  bool isAddressSelected(WalletAddress address) {
    return address.type == AddressType.receive &&
        address.index == selected.index;
  }

  String? nameForAddress(String address) => getAddress(address)?.name;

  Future<void> _addAddress(WalletAddress address) async {
    // Only the canonical P2PK address of a path is stored; the other forms
    // derive from its public key.
    final canonical = _canonical(address);
    _manager(canonical.type).updateAddress(canonical);
    _indexForms(canonical);

    return _walletAddressBox.set(canonical.key, canonical);
  }

  /// Marks the receive address used, in the form it is shown in since it may
  /// have been shared, and hands out the next one in [form] if given.
  Future<void> addNewReceiveAddress([AddressForm? form]) async {
    final current = receiveAddress;
    if (form != null) {
      // An address given out again leaves the next unused path untouched.
      final next = _receive.nextUnusedIndex;
      await _setPathForm(
        WalletAddress.keyForAddressAtIndex(
          current.index == next ? next + 1 : next,
          type: AddressType.receive,
        ),
        form,
      );
    }
    await markUsed([current.encoded]);
  }

  Future<void> addAddress(WalletAddress address) async {
    await _addAddress(address);

    fillMissingAddresses();

    notifyListeners();
  }

  Future<void> addAddresses(Iterable<WalletAddress> addresses) async {
    if (addresses.isEmpty) {
      return;
    }

    for (final address in addresses) {
      await _addAddress(address);
    }

    fillMissingAddresses();

    notifyListeners();
  }

  String? keyForAddress(String address) {
    final path = pathOfAddress(address);
    if (path == null) {
      return null;
    }
    return WalletAddress.keyForAddressAtIndex(path.index, type: path.type);
  }

  // Change to updateAddress
  Future<void> changeAddressName(WalletAddress address, String name) async {
    final canonical = _canonical(address).copyWith(name: name);
    _manager(canonical.type).updateAddress(canonical);

    await _walletAddressBox.set(canonical.key, canonical);

    notifyListeners();
  }

  Future<void> fillMissingAddresses() async {
    bool updated = false;
    for (final type in AddressType.values) {
      final manager = _manager(type);
      for (final index in manager.missingAddresses) {
        final address = await _getWalletAddress(index: index, type: type);
        manager.updateAddress(address);
        _indexForms(address);
        await _walletAddressBox.set(address.key, address);
        updated = true;
      }
    }

    if (updated) {
      notifyListeners();
    }
  }

  /// The wallet address [address] encodes, in that address's form.
  WalletAddress? getAddress(String address) {
    final path = pathOfAddress(address);
    if (path == null) {
      return null;
    }
    final canonical = _manager(path.type).addressAtIndex(path.index);
    return canonical == null ? null : inForm(canonical, path.form);
  }

  Future<void> markUsed(Iterable<String> addresses) async {
    if (addresses.isEmpty) {
      return;
    }

    for (final address in addresses) {
      final wa = getAddress(address);
      if (wa == null) {
        continue;
      }
      // A path without a form keeps the one it was first used in.
      if (!_pathForms.containsKey(wa.key)) {
        await _setPathForm(wa.key, formOf(wa));
      }
      if (wa.used) {
        continue;
      }
      await _addAddress(wa.copyWith(used: true));
    }
    fillMissingAddresses();
    notifyListeners();
  }
}
