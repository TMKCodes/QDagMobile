import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/node_settings/node_settings_notifier.dart';
import 'package:quantumdag_mobile/node_settings/node_types.dart';

void main() {
  test('a new install starts on the testnet node', () {
    expect(const NodeConfigSettings().selected, testnetNodeConfig);
    expect(testnetNodeConfig.network, QdagNetwork.testnet);
    expect(testnetNodeConfig.urls, ['hoosat.fi:44412']);
    expect(ActiveNodeConfig(config: testnetNodeConfig).networkId, 'testnet');
  });

  test('saved node lists from before the testnet node gain it', () {
    const custom = NodeConfig(
      id: 'custom',
      name: 'My node',
      urls: ['192.168.1.2:44410'],
      network: QdagNetwork.mainnet,
    );
    final old = NodeConfigSettings(
      options: IList(const [mainnetNodeConfig, custom]),
      selected: custom,
    );
    final merged = withBuiltInNodes(old);
    expect(merged.options, [mainnetNodeConfig, custom, testnetNodeConfig]);
    expect(merged.selected, custom);
    expect(withBuiltInNodes(merged), merged);
  });

  test('a node names its network, with the suffix of a numbered testnet', () {
    expect(QdagNetwork.tryParseId('quantumdag-mainnet'),
        (QdagNetwork.mainnet, ''));
    expect(QdagNetwork.tryParseId('quantumdag-testnet'),
        (QdagNetwork.testnet, ''));
    expect(QdagNetwork.tryParseId('quantumdag-testnet-b10')?.$1,
        QdagNetwork.testnet);
    expect(QdagNetwork.tryParseId('quantumdag-simnet'),
        (QdagNetwork.simnet, ''));
    expect(QdagNetwork.tryParseId('hoosat-mainnet'), isNull);
  });
}
