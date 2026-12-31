import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../qdag/qdag.dart';

part 'wallet_types.freezed.dart';
part 'wallet_types.g.dart';

@freezed
abstract class BoxKeys with _$BoxKeys {
  const factory BoxKeys({
    required String boxKey,
    required String encryptionKey,
  }) = _BoxKeys;

  factory BoxKeys.fromJson(Map<String, dynamic> json) =>
      _$BoxKeysFromJson(json);
}

@freezed
abstract class BoxInfo with _$BoxInfo {
  const factory BoxInfo({
    required BoxKeys address,
    required BoxKeys balance,
    required BoxKeys utxo,
    required BoxKeys txIndex,
    required BoxKeys tx,
  }) = _BoxInfo;

  factory BoxInfo.fromJson(Map<String, dynamic> json) =>
      _$BoxInfoFromJson(json);
}

@freezed
abstract class BoxInfoBundle with _$BoxInfoBundle {
  const factory BoxInfoBundle({
    @Default({}) Map<String, BoxInfo> byNetworkId,
    @Default(false) bool wasMigrated,
  }) = _BoxInfoBundle;

  factory BoxInfoBundle.fromJson(Map<String, dynamic> json) =>
      _$BoxInfoBundleFromJson(json);
}

@freezed
abstract class BoxInfoByNetwork with _$BoxInfoByNetwork {
  const BoxInfoByNetwork._();
  const factory BoxInfoByNetwork({
    required BoxInfo mainnet,
    required BoxInfo testnet,
    required BoxInfo devnet,
    required BoxInfo simnet,
  }) = _BoxInfoByNetwork;

  factory BoxInfoByNetwork.fromJson(Map<String, dynamic> json) =>
      _$BoxInfoByNetworkFromJson(json);

  BoxInfo getBoxInfo(QdagNetwork network) {
    switch (network) {
      case QdagNetwork.mainnet:
        return mainnet;
      case QdagNetwork.testnet:
        return testnet;
      case QdagNetwork.devnet:
        return devnet;
      case QdagNetwork.simnet:
        return simnet;
    }
  }
}

@freezed
sealed class WalletKind with _$WalletKind {
  const WalletKind._();

  const factory WalletKind.localHdSchnorr({
    @Default(false) bool viewOnly,
  }) = _WalletKindLocalHdSchnorr;

  const factory WalletKind.localHdEcdsa({
    @Default(false) bool viewOnly,
  }) = _WalletKindLocalHdEcdsa;

  const factory WalletKind.localHdLegacy({
    required String mainPubKey,
  }) = _WalletKindLocalHdLegacy;

  /// An qdagwallet multisig wallet the stored recovery phrase is one cosigner
  /// of. Its cosigners and their ML-DSA keys are kept apart, as a
  /// MultiSigWallet, since they grow as cosigners exchange keys.
  const factory WalletKind.multisig({
    @Default(false) bool ecdsa,
  }) = _WalletKindMultisig;

  factory WalletKind.fromJson(Map<String, dynamic> json) =>
      _$WalletKindFromJson(json);

  HdWalletType get type => when(
        localHdSchnorr: (_) => HdWalletType.schnorr,
        localHdEcdsa: (_) => HdWalletType.ecdsa,
        localHdLegacy: (_) => HdWalletType.legacy,
        multisig: (ecdsa) => ecdsa ? HdWalletType.ecdsa : HdWalletType.schnorr,
      );

  bool get isViewOnly => when(
        localHdSchnorr: (viewOnly) => viewOnly,
        localHdEcdsa: (viewOnly) => viewOnly,
        localHdLegacy: (_) => false,
        multisig: (_) => false,
      );

  bool get isLegacy => when(
        localHdSchnorr: (_) => false,
        localHdEcdsa: (_) => false,
        localHdLegacy: (_) => true,
        multisig: (_) => false,
      );

  bool get isMultiSig => maybeWhen(
        multisig: (_) => true,
        orElse: () => false,
      );
}

@freezed
abstract class WalletInfo with _$WalletInfo {
  WalletInfo._();
  factory WalletInfo({
    required String name,
    @Default(WalletKind.localHdSchnorr()) WalletKind kind,
    required String wid,
    @deprecated BoxInfoByNetwork? boxInfo,
    required String mainnetPublicKey, // HDPublic key base58 encoded
    @Default(false) bool usesBip39Passphrase,
  }) = _WalletInfo;

  factory WalletInfo.fromJson(Map<String, dynamic> json) =>
      _$WalletInfoFromJson(json);

  bool get isViewOnly => kind.isViewOnly;

  bool get isLegacy => kind.isLegacy;

  bool get hasValidKpub => !kind.isLegacy;

  bool get canSetPassword => !kind.isViewOnly;

  late final String settingsKey = hash('walletSettingsKey#${wid}');

  String hdPublicKey(QdagNetwork network) {
    if (network == QdagNetwork.mainnet) {
      return mainnetPublicKey;
    }

    return convertHdPublicKey(mainnetPublicKey, network);
  }

  String getShortName() {
    List<String> splitName = name.split(' ');
    if (splitName.length > 1 &&
        splitName[0].length >= 1 &&
        splitName[1].length >= 1) {
      String firstChar = splitName[0].substring(0, 1);
      String secondPart = splitName[1].substring(0, 1);
      if ((int.tryParse(splitName[1]) ?? 0) >= 10) {
        secondPart = splitName[1].substring(0, 2);
      }
      return firstChar + secondPart;
    } else if (name.length > 2) {
      return name.substring(0, 2);
    }
    return name;
  }
}

@freezed
abstract class WalletBundle with _$WalletBundle {
  const factory WalletBundle({
    IList<WalletInfo>? wallets,
    WalletInfo? selected,
  }) = _WalletBundle;

  factory WalletBundle.fromJson(Map<String, dynamic> json) =>
      _$WalletBundleFromJson(json);
}

@freezed
sealed class WalletData with _$WalletData {
  const factory WalletData.seed({
    required String name,
    required WalletKind kind,
    required String seed,
    required bool usesBip39Passphrase,
    String? mnemonic,
    String? password,
  }) = _WalletDataSeed;

  const factory WalletData.kpub({
    required String name,
    required WalletKind kind,
    required String kpub,
  }) = _WalletDataKpub;
}
