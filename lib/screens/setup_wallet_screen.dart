import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_providers.dart';
import '../app_router.dart';
import '../intro/intro_providers.dart';
import '../qdag/qdag.dart';
import '../l10n/l10n.dart';
import '../util/ui_util.dart';
import '../wallet/wallet_types.dart';
import '../wallet_address/address_discovery.dart';
import '../wallet_address/address_forms.dart';
import '../wallet_address/mldsa_key_pool.dart';
import '../wallet_address/wallet_address.dart';
import '../widgets/app_logo.dart';
import 'setup_failed_page.dart';

const _importBalanceScanMaxIndex = 1000;
const _importBalanceScanBatchSize = 100;
// ML-DSA keys cost a key generation each, so an import scans the first 100
// indexes of each key chain and level for quantum-safe addresses; "Scan more" in the
// advanced settings goes further once the pool has grown.
const _importMldsaScanSize = 100;

class SetupWalletScreen extends HookConsumerWidget {
  const SetupWalletScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final setupFailed = useState(false);
    final setupError = useRef<Object?>(null);

    final message = useState(l10n.walletSetupMessage);
    final details = useState('');

    Future<void> setupWallet() async {
      QdagClient? client;
      try {
        setupFailed.value = false;
        final introData = ref.read(introDataProvider);
        ref.read(introDataProvider.notifier).clear();

        final seed = await introData.seed;

        final WalletData walletData;
        if (introData.kpub case final kpub?) {
          final walletKind = WalletKind.localHdSchnorr(viewOnly: true);
          walletData = WalletData.kpub(
            name: introData.name ?? l10n.defaultWalletName,
            kind: walletKind,
            kpub: kpub,
          );
        } else {
          if (seed == null) {
            throw Exception('Missing seed');
          }
          WalletKind walletKind;
          if (introData.isLegacyWallet) {
            final wallet = HdWallet.forSeedHex(seed, type: HdWalletType.legacy);
            final pubKey = wallet.derivePublicKey(typeIndex: 0, index: 0);
            walletKind = WalletKind.localHdLegacy(mainPubKey: pubKey.hex);
          } else {
            walletKind = WalletKind.localHdSchnorr();
          }

          walletData = WalletData.seed(
            name: introData.name ?? l10n.defaultWalletName,
            kind: walletKind,
            seed: seed,
            usesBip39Passphrase: introData.bip39Passphrase.isNotEmpty,
            mnemonic: introData.mnemonic,
            password: introData.password,
          );
        }

        // setup wallet
        final network = ref.read(networkProvider);
        final networkId = ref.read(networkIdProvider);
        final notifier = ref.read(walletBundleProvider.notifier);
        final wallet = await notifier.setupWallet(walletData);
        await notifier.selectWallet(wallet, networkId);

        final auth = ref.read(walletAuthNotifierProvider);
        if (auth == null) throw Exception('No active wallet');
        await auth.checkEncryptedState();
        await auth.unlock(password: introData.password);

        // ML-DSA key hashes, derived from the stored seed while it's in
        // hand, so the wallet can receive to and discover quantum-safe
        // addresses without asking for the password again. A new wallet has
        // nothing to discover, so it starts with the default level; the other
        // levels follow in the background once it is open.
        var forms = wallet.isLegacy
            ? AddressFormResolver.p2pkOnly
            : const AddressFormResolver(secp256k1Forms: true);
        if (seed != null && auth.supportsMLDSA) {
          message.value = l10n.walletSetupQuantumSafeKeys;
          final count = introData.generated
              ? kMLDSAKeyPoolInitialSize
              : _importMldsaScanSize;
          final repository = ref.read(settingsRepositoryProvider);
          var pools = MlDsaKeyPools.empty;
          for (final level in introData.generated
              ? [AddressForm.defaultReceiveForm.mldsaLevel!]
              : MlDsaLevel.strongestFirst) {
            final pool = await extendMlDsaKeyPool(
              level,
              MlDsaKeyPool.empty,
              hexToBytes(seed),
              receiveCount: count,
              changeCount: count,
            );
            await repository.setMlDsaKeyPool(wallet.wid, level, pool);
            pools = pools.withPool(level, pool);
          }
          forms = AddressFormResolver(secp256k1Forms: true, mldsaPools: pools);
          message.value = l10n.walletSetupMessage;
        }

        // address discovery
        // The search has its own connection: the shared one is replaced when
        // the app goes to the background, which would end a search that can
        // take minutes.
        client = ref.read(openNodeClientProvider)();
        // It asks the node also when there is an explorer, which can only be
        // asked about one address at a time.
        final api = QdagApiService(QdagApiNode(client));
        final addressGenerator = auth.addressGenerator(network);

        final addressDiscovery = AddressDiscovery(
          client: client,
          api: api,
          addressGenerator: addressGenerator,
          forms: forms,
          addressNameCallback: (type, index) {
            return type == AddressType.receive
                ? l10n.receiveIndexParam('$index')
                : l10n.changeIndexParam('$index');
          },
        );

        WalletDiscoveryResult discovery;

        if (!introData.generated) {
          message.value = l10n.walletSetupAddressDiscovery;
          try {
            // Imported wallets need balance discovery first. The legacy
            // tx-by-tx scanner is accurate but very slow for fresh installs
            // because it checks one derived address at a time.
            discovery = await addressDiscovery.balanceDiscovery(
              startReceiveIndex: 0,
              startChangeIndex: 0,
              maxIndex: _importBalanceScanMaxIndex,
              batchSize: _importBalanceScanBatchSize,
              onProgress: (type, index) {
                final name = type == AddressType.receive
                    ? l10n.receiveIndex
                    : l10n.changeIndex;
                details.value = '$name $index / $_importBalanceScanMaxIndex';
                return true;
              },
            );

            // Addresses without coins only show in the history.
            if (api.nodeHistory case final history?) {
              discovery =
                  discovery.mergedWith(await addressDiscovery.nodeDiscovery(
                history,
                startReceiveIndex: 0,
                startChangeIndex: 0,
                count: _importMldsaScanSize,
                onProgress: (progress) => details.value =
                    l10n.walletSetupHistoryScan('${(progress * 100).round()}'),
              ));
            }

            if (discovery.receive.addresses.isEmpty) {
              discovery = (
                receive: DiscoveryResult(
                  addresses: {0: addressDiscovery.mainAddress},
                  txIds: {},
                  scanIndexes: discovery.receive.scanIndexes,
                ),
                change: discovery.change,
              );
            }
          } catch (e, st) {
            // The wallet is already stored: it opens with its first address,
            // and the user can search again once a node answers.
            ref.read(loggerProvider).e(
                  'Address discovery failed',
                  error: e,
                  stackTrace: st,
                );
            discovery = addressDiscovery.newWalletDiscoveryResult;
            if (context.mounted) {
              UIUtil.showSnackbar(l10n.walletSetupNodeUnreachable, context);
            }
          }
        } else {
          discovery = addressDiscovery.newWalletDiscoveryResult;
        }

        final walletRepository = ref.read(walletRepositoryProvider);
        await walletRepository.openWalletBoxes(wallet, networkId: networkId);

        final addressBox = ref.read(addressBoxProvider(wallet));

        await addressBox.setAll(Map.fromEntries(
          discovery.addresses.map(
            (address) => MapEntry(address.key, address),
          ),
        ));

        final txCache = ref.read(txCacheServiceProvider(wallet));
        await txCache.addWalletTxIds(discovery.txIds);

        await walletRepository.closeWalletBoxes(wallet, networkId: networkId);

        message.value = l10n.fetchingTransactions;
        details.value = '';

        appRouter.reload(context);
      } catch (e, st) {
        final log = ref.read(loggerProvider);
        log.e('Failed to create wallet', error: e, stackTrace: st);

        setupFailed.value = true;
        setupError.value = e;
      } finally {
        unawaited(client?.close());
      }
    }

    useEffect(() {
      Future.delayed(const Duration(milliseconds: 200), setupWallet);
      return null;
    }, const []);

    if (setupFailed.value) {
      return SetupFailedPage(
        error: setupError.value,
        onRestart: () => appRouter.reload(context),
      );
    }

    return Scaffold(
      backgroundColor: theme.backgroundDark,
      body: SafeArea(
        minimum: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height * 0.035,
        ),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const AppLogo(),
                  Column(
                    children: [
                      Text(
                        message.value,
                        style: styles.textStyleSettingItemHeaderLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        details.value,
                        style: styles.textStyleSettingItemHeader60,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: double.infinity,
              height: 16 + 2 * 55,
            )
          ],
        ),
      ),
    );
  }
}
