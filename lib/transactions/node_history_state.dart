import '../settings/settings_repository.dart';

/// Which addresses' history was read from the node, and up to where.
class NodeHistoryState {
  /// A chain block below the tip can still be replaced by a reorganization,
  /// so each search goes this far below where the previous one started: about
  /// two minutes of blocks.
  static const reorgMargin = 1200;

  static const empty = NodeHistoryState(blueScore: 0, addresses: {});

  final int blueScore;

  /// The ends of the addresses, which are their checksums and enough to tell
  /// them apart.
  final Set<String> addresses;

  const NodeHistoryState({required this.blueScore, required this.addresses});

  static String _key(String address) =>
      address.length <= 14 ? address : address.substring(address.length - 14);

  bool covers(String address) => addresses.contains(_key(address));

  /// How far down a search from [tip] has to go. A node whose tip is below
  /// what was read before is on another chain, such as after a testnet reset.
  int? resumeBlueScore(int tip) =>
      tip < blueScore - reorgMargin ? null : blueScore - reorgMargin;

  /// Whether moving on to [tip] saves enough of the next search to store.
  bool isOutdatedAt(int tip) => (tip - blueScore).abs() > reorgMargin ~/ 2;

  NodeHistoryState withRead(Iterable<String> read, int tip) => NodeHistoryState(
        blueScore: tip,
        addresses: {...addresses, ...read.map(_key)},
      );
}

class NodeHistoryStore {
  final SettingsRepository repository;
  final String _boxKey;

  NodeHistoryStore(
    this.repository, {
    required String wid,
    required String networkId,
  }) : _boxKey = 'nodeHistory#$wid#$networkId';

  NodeHistoryState load() {
    final stored = repository.box.tryGet<Map>(_boxKey);
    if (stored == null) {
      return NodeHistoryState.empty;
    }
    return NodeHistoryState(
      blueScore: stored['blueScore'] as int,
      addresses: (stored['addresses'] as List).cast<String>().toSet(),
    );
  }

  Future<void> save(NodeHistoryState state) => repository.box.set(_boxKey, {
        'blueScore': state.blueScore,
        'addresses': state.addresses.toList(),
      });
}
