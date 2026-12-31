import 'dart:math';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../qdag/qdag.dart';
import '../util/platform.dart';

part 'node_types.freezed.dart';
part 'node_types.g.dart';

// The maintainer's host, from the QuantumDAG README. A node's RPC is off the
// internet by default, so most users add their own node instead.
const _defaultHost = 'hoosat.fi';

const mainnetNodeConfig = NodeConfig(
  id: '57b0fe448a279d9273bf4868ec7317a3',
  name: 'QuantumDAG Mainnet',
  urls: ['$_defaultHost:$kMainnetRpcPort'],
  isSecure: false,
  network: QdagNetwork.mainnet,
);

const testnetNodeConfig = NodeConfig(
  id: 'b3f1c6a2d9e84f0c8a7e5d4c3b2a1f09',
  name: 'QuantumDAG Testnet',
  urls: ['$_defaultHost:$kTestnetPpcPort'],
  isSecure: false,
  network: QdagNetwork.testnet,
);

/// Nodes every install offers, including installs whose saved node list
/// predates one of them.
const kBuiltInNodeConfigs = [mainnetNodeConfig, testnetNodeConfig];

// For a web build that is not served by its bridge, set with
// --dart-define=QDAG_BRIDGE=https://bridge.example.com/
const _bridge = String.fromEnvironment('QDAG_BRIDGE');

/// The web bridge that the web version uses for the built-in node of
/// [network]: next to the web page at [page], unless [bridge] is set.
String bridgeForNetwork(
  QdagNetwork network, {
  required Uri page,
  String bridge = _bridge,
}) {
  final base = bridge.isEmpty ? page : Uri.parse(bridge);
  final uri = base.resolve('rpc/${network.name}');
  return uri
      .replace(scheme: uri.scheme == 'http' ? 'ws' : 'wss')
      .toString();
}

@freezed
abstract class NodeConfigSettings with _$NodeConfigSettings {
  const factory NodeConfigSettings({
    @Default(const IListConst([testnetNodeConfig, mainnetNodeConfig])) IList<NodeConfig> options,
    // Mainnet has not launched, so new installs start on testnet.
    @Default(testnetNodeConfig) NodeConfig selected,
  }) = _NodeConfigSettings;

  factory NodeConfigSettings.fromJson(Map<String, dynamic> json) =>
      _$NodeConfigSettingsFromJson(json);
}

@freezed
abstract class NodeConfig with _$NodeConfig {
  const NodeConfig._();
  const factory NodeConfig({
    required String id,
    required String name,
    @Default(false) bool isDns,
    @Default(false) bool isSecure,
    required List<String> urls,
    required QdagNetwork network,
    @Default('') String networkSuffix,
  }) = _NodeConfig;

  String get networkId => network.idWithSuffix(networkSuffix);

  factory NodeConfig.fromJson(Map<String, dynamic> json) =>
      _$NodeConfigFromJson(json);
}

@freezed
abstract class ActiveNodeConfig with _$ActiveNodeConfig {
  ActiveNodeConfig._();
  factory ActiveNodeConfig({
    required NodeConfig config,
  }) = _ActiveNodeConfig;

  String get name => config.name;
  QdagNetwork get network => config.network;

  bool get isSecure => url.contains('://')
      ? url.startsWith('wss://') || url.startsWith('https://')
      : config.isSecure;
  late final String url = kPlatformIsWeb &&
          kBuiltInNodeConfigs.any((node) => node.id == config.id)
      ? bridgeForNetwork(config.network, page: Uri.base)
      : config.urls[Random().nextInt(config.urls.length)];
  late final String networkId = config.networkId;
}

@freezed
abstract class AddNodeSheetState with _$AddNodeSheetState {
  const factory AddNodeSheetState({
    @Default(true) bool showNameHint,
    @Default(true) bool showUrlHint,
    @Default('') String nameValidationText,
    @Default('') String urlValidationText,
  }) = _AddNodeSheetState;
}
