import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_providers.dart';
import 'node_settings_notifier.dart';
import 'node_types.dart';

final qdagNodeSettingsProvider =
    StateNotifierProvider<NodeSettingsNotifier, NodeConfigSettings>((ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  final notifier = NodeSettingsNotifier(repository);
  return notifier;
});

final qdagNodeOptionsProvider = Provider((ref) {
  final settings = ref.watch(qdagNodeSettingsProvider);
  return settings.options;
});

final qdagNodeConfigProvider = Provider((ref) {
  final settings = ref.watch(qdagNodeSettingsProvider);
  return ActiveNodeConfig(config: settings.selected);
});
