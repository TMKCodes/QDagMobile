import 'package:freezed_annotation/freezed_annotation.dart';

part 'block_explorers.freezed.dart';
part 'block_explorers.g.dart';

/// A qdagexplorer website. It serves its REST API under /api.
@freezed
abstract class BlockExplorer with _$BlockExplorer {
  const BlockExplorer._();
  const factory BlockExplorer({required String url}) = _BlockExplorer;

  String urlForAddress(String address) => '$url/addresses/$address';
  String urlForTx(String hash) => '$url/transactions/$hash';
  String get apiUrl => '$url/api';

  /// The explorer at the address the user typed, or null when it isn't one.
  static BlockExplorer? tryParse(String input) {
    var text = input.trim();
    if (text.isEmpty || text.contains(RegExp(r'\s'))) {
      return null;
    }
    if (!text.contains('://')) {
      text = 'https://$text';
    }
    final uri = Uri.tryParse(text);
    if (uri == null ||
        uri.host.isEmpty ||
        !(uri.isScheme('http') || uri.isScheme('https'))) {
      return null;
    }
    return BlockExplorer(url: text.replaceFirst(RegExp(r'/+$'), ''));
  }

  factory BlockExplorer.fromJson(Map<String, dynamic> json) =>
      _$BlockExplorerFromJson(json);
}
