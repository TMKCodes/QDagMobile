import 'package:freezed_annotation/freezed_annotation.dart';

import '../../qdag/qdag.dart';
import '../wallet_address.dart';

part 'address_discovery_types.freezed.dart';

@freezed
abstract class ScanIndexes with _$ScanIndexes {
  const ScanIndexes._();

  const factory ScanIndexes({
    int? start,
    int? scanned,
    int? last,
  }) = _ScanIndexes;

  static const empty = ScanIndexes(start: null, scanned: null, last: null);

  int get nextScanStart => (scanned ?? start ?? -1) + 1;
}

typedef ScanIndexesPair = ({ScanIndexes receive, ScanIndexes change});

class DiscoveryResult {
  final Map<int, WalletAddress> addresses;
  final Set<ApiTxId> txIds;
  final ScanIndexes scanIndexes;

  const DiscoveryResult({
    required this.addresses,
    required this.txIds,
    required this.scanIndexes,
  });

  DiscoveryResult mergedWith(DiscoveryResult other) => DiscoveryResult(
        addresses: {...addresses, ...other.addresses},
        txIds: txIds.union(other.txIds),
        scanIndexes: scanIndexes,
      );
}

typedef WalletDiscoveryResult = ({
  DiscoveryResult receive,
  DiscoveryResult change,
});

extension WalletDiscoveryResultHelper on WalletDiscoveryResult {
  Iterable<WalletAddress> get addresses =>
      receive.addresses.values.followedBy(change.addresses.values);
  Set<ApiTxId> get txIds => receive.txIds.union(change.txIds);

  /// Both results' addresses, as found by two searches of the same wallet.
  WalletDiscoveryResult mergedWith(WalletDiscoveryResult other) => (
        receive: receive.mergedWith(other.receive),
        change: change.mergedWith(other.change),
      );

  bool get isEmpty => receive.addresses.isEmpty && change.addresses.isEmpty;
  bool get isNotEmpty => !isEmpty;
}
