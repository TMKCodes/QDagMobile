import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../qdag/qdag.dart';
import '../util/encryption_util.dart';
import '../wallet/wallet_types.dart';
import '../wallet/wallet_vault.dart';
import '../wallet_address/mldsa_key_pool.dart';
import 'wallet_auth_types.dart';

Uint8List _computeSignDataSchnorr(List<Uint8List> params) {
  return signSchnorr(hash: params.first, privateKey: params.last);
}

class _SignInputsRequest {
  final Uint8List bip39Seed;
  final HdWalletType walletType;
  final InputSpendType type;
  final int typeIndex;
  final int index;
  final List<Uint8List> schnorrSighashes;

  const _SignInputsRequest({
    required this.bip39Seed,
    required this.walletType,
    required this.type,
    required this.typeIndex,
    required this.index,
    required this.schnorrSighashes,
  });
}

List<InputSignature> _computeSignInputs(_SignInputsRequest request) {
  try {
    return signWalletInputs(
      bip39Seed: request.bip39Seed,
      walletType: request.walletType,
      type: request.type,
      typeIndex: request.typeIndex,
      index: request.index,
      schnorrSighashes: request.schnorrSighashes,
    );
  } finally {
    request.bip39Seed.fillRange(0, request.bip39Seed.length, 0);
  }
}

class WalletAuthNotifier extends StateNotifier<WalletAuth> {
  final WalletVault walletVault;

  WalletAuthNotifier(this.walletVault, WalletAuth auth) : super(auth);

  static Future<Uint8List> computeSignDataSchnorr(
    Uint8List data,
    Uint8List privateKey,
  ) {
    return compute(_computeSignDataSchnorr, [data, privateKey]);
  }

  Future<void> checkEncryptedState() async {
    final isEncrypted = await walletVault.seedIsEncrypted();
    state = state.copyWith(isEncrypted: isEncrypted);
  }

  bool get walletIsLocked => state.isLocked;
  bool get walletIsEncrypted => state.isEncrypted;

  bool get walletIsLegacy => state.wallet.isLegacy;

  HdWalletType get walletType => state.wallet.kind.type;

  /// Legacy (KDX) and view-only wallets have no BIP39 seed to derive
  /// ML-DSA keys from.
  bool get supportsMLDSA =>
      !state.wallet.isViewOnly && !state.wallet.isLegacy;

  /// Whether the seed can be read now without asking for the password.
  bool get seedAvailable => !state.isLocked && !needsPasswordAuth;

  /// Extends [pool] with the [level] key hashes of the wallet's stored seed.
  Future<MlDsaKeyPool> deriveMlDsaKeyPool(
    MlDsaLevel level,
    MlDsaKeyPool pool, {
    required int receiveCount,
    required int changeCount,
  }) async {
    if (!supportsMLDSA) {
      throw UnsupportedError('This wallet has no ML-DSA keys');
    }
    final seed = hexToBytes(await _getSeed());
    try {
      return await extendMlDsaKeyPool(
        level,
        pool,
        seed,
        receiveCount: receiveCount,
        changeCount: changeCount,
        // A multisig wallet's pool holds this cosigner's multisig keys.
        multisig: state.wallet.kind.isMultiSig,
      );
    } finally {
      seed.fillRange(0, seed.length, 0);
    }
  }

  bool get needsPasswordAuth =>
      state.isEncrypted && state.encryptedSecret == null;

  Future<String> _getSeed() async {
    if (state.isLocked) {
      throw Exception('Wallet is locked');
    }

    if (!state.isEncrypted) {
      final seed = await walletVault.getSeed();

      if (EncryptionUtil.isEncryptedHex(seed)) {
        throw Exception('Seed is password protected');
      }
      return seed;
    }

    final secret = state.encryptedSecret;
    if (secret == null) {
      throw Exception('Wallet is encrypted');
    }

    final sessionKey = await walletVault.getSessionKey();
    return EncryptionUtil.decryptHex(secret, sessionKey);
  }

  /// This wallet's multisig cosigner key on [network]: the extended public
  /// key its recovery phrase gives other cosigners (qdagwallet
  /// MasterPublicKeyFromMnemonic with isMultisig).
  Future<String> multiSigExtendedPublicKey(QdagNetwork network) async {
    final seed = hexToBytes(await _getSeed());
    try {
      return multiSigExtendedPublicKeyFromSeed(
        seed,
        networkType: networkTypeForNetwork(network),
      );
    } finally {
      seed.fillRange(0, seed.length, 0);
    }
  }

  /// Signs every input of [pskt] this wallet is a cosigner of, off the UI
  /// isolate, and returns the signed copy and how many slots it signed.
  Future<({PartiallySignedTransaction pskt, int signed})> signPskt(
    PartiallySignedTransaction pskt,
    QdagNetwork network,
  ) async {
    final seed = hexToBytes(await _getSeed());
    try {
      final result = await compute(_signPskt, (
        pskt: pskt.serialize(),
        seed: seed,
        network: network,
      ));
      return (
        pskt: PartiallySignedTransaction.deserialize(result.pskt),
        signed: result.signed,
      );
    } finally {
      seed.fillRange(0, seed.length, 0);
    }
  }

  /// Signs [data] with the Schnorr key at the path (personal messages).
  Future<Uint8List> sign(
    Uint8List data, {
    required int typeIndex,
    required int index,
  }) async {
    final walletKind = state.wallet.kind;

    final seed = await _getSeed();
    final wallet = HdWallet.forSeedHex(seed, type: walletKind.type);
    final keyPair = wallet.deriveKeyPair(typeIndex: typeIndex, index: index);
    final signature = await computeSignDataSchnorr(data, keyPair.privateKey);
    return signature;
  }

  /// Signs transaction inputs of [type] with the key at the path: Schnorr or
  /// ECDSA by the wallet's kind for secp256k1 inputs, ML-DSA for
  /// quantum-safe ones. Runs off the UI isolate; ML-DSA signing is
  /// expensive in pure Dart.
  Future<List<InputSignature>> signInputs({
    required List<Uint8List> schnorrSighashes,
    required InputSpendType type,
    required int typeIndex,
    required int index,
  }) async {
    final seed = hexToBytes(await _getSeed());
    return compute(
      _computeSignInputs,
      _SignInputsRequest(
        bip39Seed: seed,
        walletType: state.wallet.kind.type,
        type: type,
        typeIndex: typeIndex,
        index: index,
        schnorrSighashes: schnorrSighashes,
      ),
    );
  }

  Future<Uint8List> publicKeyForPath({
    required int typeIndex,
    required int index,
  }) async {
    final seed = await _getSeed();
    final wallet = HdWallet.forSeedHex(seed, type: state.wallet.kind.type);
    final keyPair = wallet.deriveKeyPair(typeIndex: typeIndex, index: index);
    return keyPair.publicKey;
  }

  Future<bool> hasMnemonic() => walletVault.hasMnemonic();

  Future<List<String>> getMnemonic({String? password}) async {
    final mnemonic = await walletVault.getMnemonic(password: password);
    return mnemonic.split(' ');
  }

  void lock() {
    state = state.copyWith(
      isLocked: true,
      encryptedSecret: null,
    );
  }

  Future<bool> unlock({String? password}) async {
    if (state.isEncrypted && password != null) {
      try {
        await _unlockWithPassword(password);
        return true;
      } catch (_) {
        return false;
      }
    }
    state = state.copyWith(isLocked: false);
    return true;
  }

  Future<void> _unlockWithPassword(String password) async {
    final seed = await walletVault.getSeed(password: password);

    final sessionKey = await walletVault.updateSessionKey();
    final encryptedSecret = EncryptionUtil.encryptHex(seed, sessionKey);

    state = state.copyWith(
      encryptedSecret: encryptedSecret,
      isLocked: false,
      isEncrypted: true,
    );
  }

  Future<void> setPassword(String password) async {
    try {
      final seed = await walletVault.getSeed();
      if (EncryptionUtil.isEncryptedHex(seed)) {
        throw Exception('Wallet is password protected');
      }
      final mnemonic = await walletVault.getMnemonic();
      final sessionKey = await walletVault.updateSessionKey();
      final encryptedSecret = EncryptionUtil.encryptHex(seed, sessionKey);

      await walletVault.setSeed(
        seed,
        mnemonic: mnemonic,
        password: password,
      );

      state = state.copyWith(
        encryptedSecret: encryptedSecret,
        isEncrypted: true,
      );
    } catch (e) {
      throw Exception('Failed to set password');
    }
  }

  Future<void> removePassword(String password) async {
    try {
      final seed = await walletVault.getSeed(password: password);
      final mnemonic = await walletVault.getMnemonic(password: password);

      await walletVault.setSeed(seed, mnemonic: mnemonic);

      state = state.copyWith(
        encryptedSecret: null,
        isEncrypted: false,
      );
    } catch (e) {
      throw Exception('Failed to remove password');
    }
  }

  Future<Uint8List> _pubKeyLegacy({
    required int typeIndex,
    required int index,
  }) async {
    final seed = await _getSeed();
    final wallet = HdWallet.forSeedHex(seed, type: HdWalletType.legacy);
    final keyPair = wallet.deriveKeyPair(
      typeIndex: typeIndex,
      index: index,
    );
    return keyPair.publicKey;
  }

  /// The wallet's address generator on [network]. A multisig wallet needs
  /// its cosigners, [multiSig]; its own key is the wallet's public key.
  HdAddressGenerator addressGenerator(
    QdagNetwork network, {
    MultiSigWallet? multiSig,
  }) {
    final wallet = state.wallet;
    final prefix = addressPrefixForNetwork(network);
    final hdPubKey = wallet.hdPublicKey(network);

    return state.wallet.kind.when(
      multisig: (_) {
        if (multiSig == null) {
          throw StateError('The multisig wallet has no cosigners');
        }
        final view = multiSig.forNetwork(network);
        return MultiSigAddressGenerator(
          wallet: view,
          cosigner: view.cosignerIndexOf(wallet.mainnetPublicKey),
        );
      },
      localHdSchnorr: (_) => SchnorrAddressGenerator(
        hdPublicKey: hdPubKey,
        addressPrefix: prefix,
      ),
      localHdEcdsa: (_) => EcdsaAddressGenerator(
        hdPublicKey: hdPubKey,
        addressPrefix: prefix,
      ),
      localHdLegacy: (mainPubKey) => LegacyAddressGenerator(
        pubKeyCallback: _pubKeyLegacy,
        mainAddress: Address.publicKey(
          prefix: prefix,
          publicKey: hexToBytes(mainPubKey),
        ),
      ),
    );
  }
}

({Uint8List pskt, int signed}) _signPskt(
  ({Uint8List pskt, Uint8List seed, QdagNetwork network}) request,
) {
  final pskt = PartiallySignedTransaction.deserialize(request.pskt);
  try {
    final signed = signPskt(
      pskt,
      bip39Seed: request.seed,
      network: request.network,
    );
    return (pskt: pskt.serialize(), signed: signed);
  } finally {
    request.seed.fillRange(0, request.seed.length, 0);
  }
}
