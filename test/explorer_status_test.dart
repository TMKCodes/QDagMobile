import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/settings/block_explorer_settings.dart';
import 'package:quantumdag_mobile/settings/block_explorers.dart';

/// An explorer whose transaction count fails until told otherwise.
class _FlakyApi extends QdagApiExplorer {
  _FlakyApi() : super('');

  bool down = true;

  @override
  Future<int> getTxCount({
    required String address,
    int retryCount = 3,
    Duration retryDelay = const Duration(seconds: 1),
  }) async {
    if (down) {
      throw Exception('explorer down');
    }
    return 1;
  }
}

void main() {
  test('history requests report whether they succeeded', () async {
    final api = _FlakyApi();
    final results = <bool>[];
    final service = QdagApiService(api, onResult: results.add);

    await expectLater(service.getTxCountForAddress('a'), throwsException);
    api.down = false;
    expect(await service.getTxCountForAddress('a'), 1);

    expect(results, [false, true]);
  });

  test('without an explorer, nothing is behind', () async {
    final api = QdagApiNode(VoidQdagClient());
    expect(await api.getHealth(), ExplorerHealth.upToDate);
  });

  test('testnet has an explorer until the user removes or replaces it', () {
    final testnet = QdagNetwork.testnet.idWithSuffix();
    String? url(BlockExplorerSettings settings, String networkId) =>
        settings.explorerForNetwork(networkId)?.url;

    const fresh = BlockExplorerSettings();
    expect(url(fresh, testnet), 'https://explorer.hoosat.fi');
    expect(url(fresh, QdagNetwork.mainnet.idWithSuffix()), isNull);
    expect(url(fresh, QdagNetwork.devnet.idWithSuffix()), isNull);

    // Also after a restart.
    BlockExplorerSettings saved(BlockExplorer? explorer) =>
        BlockExplorerSettings.fromJson(
          fresh.withExplorer(explorer, networkId: testnet).toJson(),
        );
    expect(url(saved(null), testnet), isNull);
    expect(
      url(saved(const BlockExplorer(url: 'https://a.example')), testnet),
      'https://a.example',
    );
  });

  test('an explorer is the web address the user typed', () {
    String? url(String input) => BlockExplorer.tryParse(input)?.url;
    expect(url(' https://explorer.example/ '), 'https://explorer.example');
    expect(url('192.168.1.2:8080'), 'https://192.168.1.2:8080');
    expect(url('http://localhost:3000'), 'http://localhost:3000');
    expect(url('ftp://explorer.example'), isNull);
    expect(url('not an address'), isNull);
    expect(url(''), isNull);
    expect(
      BlockExplorer.tryParse('a.example')!.apiUrl,
      'https://a.example/api',
    );
  });
}
