import 'bip32/bip32.dart';

const String kQdagNetworkMainnet = 'quantumdag-mainnet';
const String kQdagNetworkTestnet = 'quantumdag-testnet';
const String kQdagNetworkSimnet = 'quantumdag-simnet';
const String kQdagNetworkDevnet = 'quantumdag-devnet';

const String kQdagNetworkIdMainnet = '$kQdagNetworkMainnet';
const String kQdagNetworkIdTestnet = '$kQdagNetworkTestnet';
const String kQdagNetworkIdSimnet = '$kQdagNetworkSimnet';
const String kQdagNetworkIdDevnet = '$kQdagNetworkDevnet';

const int kMainnetRpcPort = 44410;
const int kTestnetPpcPort = 44412;
const int kSimnetRpcPort = 44414;
const int kDevnetRpcPort = 44416;

enum QdagNetwork {
  mainnet,
  testnet,
  devnet,
  simnet;

  static QdagNetwork? tryParse(String network) => tryParseId(network)?.$1;

  /// The network and suffix of a name a node reports, such as
  /// "quantumdag-testnet" or "quantumdag-testnet-b5".
  static (QdagNetwork, String)? tryParseId(String name) {
    final parts = name.split('-');
    if (parts.length < 2 || parts.first != 'quantumdag') {
      return null;
    }
    for (final network in values) {
      if (network.name == parts[1]) {
        return (network, parts.skip(2).join('-'));
      }
    }
    return null;
  }

  String idWithSuffix([String suffix = '']) {
    if (suffix.isNotEmpty) {
      return name + '-$suffix';
    }
    return name;
  }

  int get defaultRpcPort => switch (this) {
        QdagNetwork.mainnet => kMainnetRpcPort,
        QdagNetwork.testnet => kTestnetPpcPort,
        QdagNetwork.simnet => kSimnetRpcPort,
        QdagNetwork.devnet => kDevnetRpcPort
      };
}

QdagNetwork networkForPort(int port) {
  switch (port) {
    case kMainnetRpcPort:
      return QdagNetwork.mainnet;
    case kTestnetPpcPort:
      return QdagNetwork.testnet;
    case kSimnetRpcPort:
      return QdagNetwork.simnet;
    case kDevnetRpcPort:
      return QdagNetwork.devnet;
    default:
      return QdagNetwork.mainnet;
  }
}

QdagNetwork networkForKpub(String kpub) {
  return switch (kpub.substring(0, 4)) {
    'kpub' => QdagNetwork.mainnet,
    'ktub' => QdagNetwork.testnet,
    'ksub' => QdagNetwork.simnet,
    'kdub' => QdagNetwork.devnet,
    _ => QdagNetwork.mainnet,
  };
}

NetworkType networkTypeForNetwork(QdagNetwork network) {
  switch (network) {
    case QdagNetwork.mainnet:
      return qdagMainnet;
    case QdagNetwork.testnet:
      return qdagTestnet;
    case QdagNetwork.devnet:
      return qdagDevnet;
    case QdagNetwork.simnet:
      return qdagSimnet;
  }
}

final qdagMainnet = NetworkType(
  messagePrefix: 'QuantumDAG Signed Message:\n',
  bech32: 'quantumdag',
  bip32: Bip32Type(
    public: 0x038f332e,
    private: 0x038f2ef4,
  ),
  wif: 0x80,
  pubKeyHash: 0x00,
  scriptHash: 0x05,
  opreturnSize: 80,
);

final qdagTestnet = NetworkType(
  messagePrefix: 'QuantumDAG Signed Message:\n',
  bech32: 'quantumdagtest',
  wif: 0xef,
  bip32: Bip32Type(
    public: 0x0390a241,
    private: 0x03909e07,
  ),
  pubKeyHash: 0x00,
  scriptHash: 0x05,
  opreturnSize: 80,
);

final qdagSimnet = NetworkType(
  messagePrefix: 'QuantumDAG Signed Message:\n',
  bech32: 'quantumdagsim',
  wif: 0x64,
  bip32: Bip32Type(
    public: 0x0390467d,
    private: 0x03904242,
  ),
  pubKeyHash: 0x00,
  scriptHash: 0x05,
  opreturnSize: 80,
);

final qdagDevnet = NetworkType(
  messagePrefix: 'QuantumDAG Signed Message:\n',
  bech32: 'quantumdagdev',
  wif: 0xef,
  bip32: Bip32Type(
    public: 0x038b41ba,
    private: 0x038b3d80,
  ),
  pubKeyHash: 0x00,
  scriptHash: 0x05,
  opreturnSize: 80,
);
