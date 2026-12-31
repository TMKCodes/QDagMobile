import 'dart:convert';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/core_providers.dart';
import '../qdag/qdag.dart';
import '../settings/settings_providers.dart';
import '../settings/settings_repository.dart';
import '../wallet_auth/wallet_auth_providers.dart';

/// A multisig transaction waiting for its cosigners' signatures.
class PendingPskt {
  final PartiallySignedTransaction pskt;
  final DateTime created;

  const PendingPskt({required this.pskt, required this.created});

  /// Stays the same as cosigners sign.
  String get id => blake2b256(hexToBytes(pskt.unsignedKey)).hex;

  Map<String, dynamic> toJson() => {
        'pskt': pskt.serialize().hex,
        'created': created.millisecondsSinceEpoch,
      };

  factory PendingPskt.fromJson(Map<String, dynamic> json) => PendingPskt(
        pskt: PartiallySignedTransaction.deserialize(
            hexToBytes(json['pskt'] as String)),
        created: DateTime.fromMillisecondsSinceEpoch(json['created'] as int),
      );
}

extension PendingPsktStorage on SettingsRepository {
  static String _key(String wid, String networkId) =>
      hash('pendingPskts#$wid#$networkId');

  List<PendingPskt> getPendingPskts(String wid, String networkId) {
    final stored = box.tryGet<String>(_key(wid, networkId));
    if (stored == null) return [];
    return [
      for (final json in (jsonDecode(stored) as List))
        PendingPskt.fromJson((json as Map).cast<String, dynamic>()),
    ];
  }

  Future<void> setPendingPskts(
    String wid,
    String networkId,
    List<PendingPskt> pskts,
  ) =>
      box.set(_key(wid, networkId),
          jsonEncode([for (final p in pskts) p.toJson()]));
}

class PendingPsktsNotifier extends StateNotifier<IList<PendingPskt>> {
  final SettingsRepository repository;
  final String wid;
  final String networkId;

  PendingPsktsNotifier({
    required this.repository,
    required this.wid,
    required this.networkId,
  }) : super(IList(repository.getPendingPskts(wid, networkId)));

  Future<void> _save(IList<PendingPskt> pskts) async {
    state = pskts;
    await repository.setPendingPskts(wid, networkId, pskts.toList());
  }

  /// Keeps [pskt]; if it is a copy of one already kept, adds its signatures
  /// to that one instead. Returns the kept transaction.
  Future<PendingPskt> add(PartiallySignedTransaction pskt) async {
    final added = PendingPskt(pskt: pskt, created: DateTime.now());
    final index = state.indexWhere((p) => p.id == added.id);
    if (index < 0) {
      await _save(state.insert(0, added));
      return added;
    }
    final kept = state[index].pskt.copy();
    mergePskt(kept, pskt);
    final updated = PendingPskt(pskt: kept, created: state[index].created);
    await _save(state.replace(index, updated));
    return updated;
  }

  Future<void> remove(String id) => _save(state.removeWhere((p) => p.id == id));
}

final pendingPsktsProvider =
    StateNotifierProvider.autoDispose<PendingPsktsNotifier, IList<PendingPskt>>(
        (ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  final wallet = ref.watch(walletProvider);
  final networkId = ref.watch(networkIdProvider);
  return PendingPsktsNotifier(
    repository: repository,
    wid: wallet.wid,
    networkId: networkId,
  );
});
