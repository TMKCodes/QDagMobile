import 'package:freezed_annotation/freezed_annotation.dart';

import 'block_explorers.dart';

part 'block_explorer_settings.freezed.dart';
part 'block_explorer_settings.g.dart';

@freezed
abstract class BlockExplorerSettings with _$BlockExplorerSettings {
  const BlockExplorerSettings._();

  const factory BlockExplorerSettings({
    /// What the user chose, by network ID.
    @Default({}) Map<String, BlockExplorer> selection,
  }) = _BlockExplorerSettings;

  /// Explorers used until the user chooses. explorer.hoosat.fi follows the
  /// testnet only.
  static const _defaults = {
    'testnet': BlockExplorer(url: 'https://explorer.hoosat.fi'),
  };

  /// The network's explorer, or null when its history comes from the node.
  BlockExplorer? explorerForNetwork(String networkId) {
    final explorer = selection[networkId] ?? _defaults[networkId];
    return explorer == null || explorer.url.isEmpty ? null : explorer;
  }

  /// These settings with [explorer], or none, for the network.
  BlockExplorerSettings withExplorer(
    BlockExplorer? explorer, {
    required String networkId,
  }) => copyWith(
    selection: {
      ...selection,
      // An empty one, so that "none" is kept over the default.
      networkId: explorer ?? const BlockExplorer(url: ''),
    },
  );

  factory BlockExplorerSettings.fromJson(Map<String, dynamic> json) =>
      _$BlockExplorerSettingsFromJson(json);
}
