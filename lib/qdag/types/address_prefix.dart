enum AddressPrefix {
  unknown,
  qdag,
  qdagTest,
  qdagDev,
  qdagSim;

  static AddressPrefix parseBech32Prefix(String prefix) {
    switch (prefix) {
      case 'quantumdag':
        return AddressPrefix.qdag;
      case 'quantumdagtest':
        return AddressPrefix.qdagTest;
      case 'quantumdagdev':
        return AddressPrefix.qdagDev;
      case 'quantumdagsim':
        return AddressPrefix.qdagSim;
      default:
        return AddressPrefix.unknown;
    }
  }

  // Bech32 prefixes from QDAG util/address.go.
  @override
  String toString() => switch (this) {
        AddressPrefix.unknown => 'unknown',
        AddressPrefix.qdag => 'quantumdag',
        AddressPrefix.qdagTest => 'quantumdagtest',
        AddressPrefix.qdagDev => 'quantumdagdev',
        AddressPrefix.qdagSim => 'quantumdagsim',
      };
}
