import 'dart:math';

import 'package:flutter/foundation.dart';

import '../qdag/browser_pause.dart';
import '../qdag/qdag.dart';
import '../qdag/pq/mldsa_derivation.dart';
import '../settings/settings_repository.dart';

/// How many key hashes of each ML-DSA level a wallet derives per key chain up
/// front.
/// The address managers keep 30 unused addresses ahead of the last used
/// one, so this covers a fresh wallet; the pool grows with use.
const kMLDSAKeyPoolInitialSize = 50;

/// The public key hashes of a wallet's keys of one ML-DSA level, by key chain and index.
///
/// ML-DSA public keys cannot be derived from an extended public key, only
/// from the seed, so - like qdagwallet's keys file - the wallet derives them
/// while it can reach the seed and keeps only the hashes. They are no more
/// sensitive than the addresses they encode, and the same on every network.
@immutable
class MlDsaKeyPool {
  final List<Uint8List> receive;
  final List<Uint8List> change;

  const MlDsaKeyPool({required this.receive, required this.change});

  static const empty = MlDsaKeyPool(receive: [], change: []);

  bool get isEmpty => receive.isEmpty && change.isEmpty;

  List<Uint8List> _chain(int typeIndex) => typeIndex == 0 ? receive : change;

  int size(int typeIndex) => _chain(typeIndex).length;

  Uint8List? hashAt({required int typeIndex, required int index}) {
    final chain = _chain(typeIndex);
    return index < chain.length ? chain[index] : null;
  }

  MlDsaKeyPool withAppended(int typeIndex, List<Uint8List> hashes) =>
      typeIndex == 0
          ? MlDsaKeyPool(receive: [...receive, ...hashes], change: change)
          : MlDsaKeyPool(receive: receive, change: [...change, ...hashes]);

  Map<String, dynamic> toJson() => {
        'receive': receive.map((hash) => hash.hex).toList(),
        'change': change.map((hash) => hash.hex).toList(),
      };

  factory MlDsaKeyPool.fromJson(Map<String, dynamic> json) => MlDsaKeyPool(
        receive:
            (json['receive'] as List).cast<String>().map(hexToBytes).toList(),
        change:
            (json['change'] as List).cast<String>().map(hexToBytes).toList(),
      );
}

/// The wallet's key pool of each ML-DSA level.
@immutable
class MlDsaKeyPools {
  final Map<MlDsaLevel, MlDsaKeyPool> _pools;

  const MlDsaKeyPools(this._pools);

  static const empty = MlDsaKeyPools({});

  MlDsaKeyPool operator [](MlDsaLevel level) =>
      _pools[level] ?? MlDsaKeyPool.empty;

  bool get isEmpty => _pools.values.every((pool) => pool.isEmpty);

  /// Whether every level reaches the sizes.
  bool covers({required int receiveCount, required int changeCount}) =>
      MlDsaLevel.values.every((level) =>
          this[level].size(0) >= receiveCount &&
          this[level].size(1) >= changeCount);

  MlDsaKeyPools withPool(MlDsaLevel level, MlDsaKeyPool pool) =>
      MlDsaKeyPools({..._pools, level: pool});
}

List<Uint8List> _computeHashes(
  ({
    MlDsaLevel level,
    Uint8List seed,
    int typeIndex,
    int start,
    int count,
    bool multisig,
  }) request,
) {
  try {
    return [
      for (var index = request.start;
          index < request.start + request.count;
          index++)
        mldsaPublicKeyHash(
          request.level,
          request.seed,
          typeIndex: request.typeIndex,
          index: index,
          multisig: request.multisig,
        ),
    ];
  } finally {
    request.seed.fillRange(0, request.seed.length, 0);
  }
}

/// Extends [pool], of [level], to at least [receiveCount] and [changeCount] hashes, deriving
/// the missing ones from [bip39Seed] off the UI isolate. [multisig] derives
/// the seed's multisig cosigner keys instead of its single-sig keys.
Future<MlDsaKeyPool> extendMlDsaKeyPool(
  MlDsaLevel level,
  MlDsaKeyPool pool,
  Uint8List bip39Seed, {
  required int receiveCount,
  required int changeCount,
  bool multisig = false,
}) async {
  var extended = pool;
  for (final (typeIndex, count) in [(0, receiveCount), (1, changeCount)]) {
    final start = extended.size(typeIndex);
    if (count <= start) continue;
    final hashes = <Uint8List>[];
    final step = stepsBetweenPauses(count - start);
    for (var next = start; next < count; next += step) {
      await pauseForBrowser();
      hashes.addAll(await compute(_computeHashes, (
        level: level,
        seed: Uint8List.fromList(bip39Seed),
        typeIndex: typeIndex,
        start: next,
        count: min(step, count - next),
        multisig: multisig,
      )));
    }
    extended = extended.withAppended(typeIndex, hashes);
  }
  return extended;
}

extension MlDsaKeyPoolStorage on SettingsRepository {
  static String _key(String wid, MlDsaLevel level) =>
      hash('mldsa${level.number}KeyPool#$wid');

  MlDsaKeyPools getMlDsaKeyPools(String wid) => MlDsaKeyPools({
        for (final level in MlDsaLevel.values)
          if (box.tryGet<MlDsaKeyPool>(_key(wid, level),
                  typeFactory: MlDsaKeyPool.fromJson)
              case final pool?)
            level: pool,
      });

  Future<void> setMlDsaKeyPool(
    String wid,
    MlDsaLevel level,
    MlDsaKeyPool pool,
  ) =>
      box.set(_key(wid, level), pool.toJson());

  static String _formKey(String wid) => hash('receiveAddressForm#$wid');

  AddressForm getReceiveAddressForm(String wid) =>
      AddressForm.tryParse(box.tryGet<String>(_formKey(wid))) ??
      AddressForm.defaultReceiveForm;

  Future<void> setReceiveAddressForm(String wid, AddressForm form) =>
      box.set(_formKey(wid), form.name);

  static String _addressFormsKey(String wid, String networkId) =>
      hash('addressForms#$wid#$networkId');

  /// The form of each of the wallet's addresses on [networkId], by
  /// WalletAddress.key.
  Map<String, AddressForm> getAddressForms(String wid, String networkId) {
    final stored = box.tryGet<Map>(_addressFormsKey(wid, networkId));
    return {
      for (final MapEntry(:key, :value) in (stored ?? const {}).entries)
        if (value is String)
          if (AddressForm.tryParse(value) case final form?) '$key': form,
    };
  }

  Future<void> setAddressForms(
    String wid,
    String networkId,
    Map<String, AddressForm> forms,
  ) =>
      box.set(_addressFormsKey(wid, networkId), {
        for (final MapEntry(:key, :value) in forms.entries) key: value.name,
      });
}
