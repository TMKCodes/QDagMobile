import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/qdag/pq/mldsa_derivation.dart';
import 'package:quantumdag_mobile/intro/import_seed_options.dart';
import 'package:quantumdag_mobile/intro/intro_data_notifier.dart';
import 'package:quantumdag_mobile/l10n/app_localizations_en.dart';

import 'support/qdag_vectors.dart';

void main() {
  final mnemonic = qdagVectors['mnemonic'] as String;
  // The official BIP39 vector for this mnemonic with "TREZOR".
  const trezorSeed =
      'bda85446c68413707090a52022edd26a1c9462295029f2e60cd7c4f2bbd3097170af7a4d73245cafa9c3cca8d561a7c3de6f5d4a10be8ed2a5e608d68f92fcc8';

  test('a normal import stores the empty-passphrase seed qdagwallet uses', () async {
    final notifier = IntroDataNotifier()..setMnemonic(mnemonic);
    expect(await notifier.state.seed, qdagVectors['bip39Seed']);
    // setup_wallet_screen records usesBip39Passphrase from this.
    expect(notifier.state.bip39Passphrase.isNotEmpty, isFalse);
  });

  test('restoring with a passphrase stores the passphrase seed', () async {
    final notifier = IntroDataNotifier()
      ..setBip39Passphrase('TREZOR')
      ..setMnemonic(mnemonic);
    final seed = await notifier.state.seed;
    expect(seed, trezorSeed);
    expect(notifier.state.bip39Passphrase.isNotEmpty, isTrue);

    // Its ML-DSA-44 keys come from that stored seed (the TREZOR vectors in
    // test/fixtures/mldsa44_abandon_art.txt).
    expect(
      mldsaPublicKeyHash(MlDsaLevel.mldsa44, hexToBytes(seed!),
              typeIndex: 0, index: 0)
          .hex,
      '371f89f186c32f0c81d7b4bf5408ba931efeb48ee95e8b6a84095cd71c7fb6e2',
    );
  });

  test('a generated mnemonic cannot take a passphrase', () {
    final notifier = IntroDataNotifier()..setBip39Passphrase('TREZOR');
    expect(() => notifier.generateNewMnemonic(), throwsException);
  });

  test('the advanced import option is the passphrase restore', () {
    expect(ImportSeedOptions.values, [ImportSeedOptions.restoreWithPassphrase]);
    expect(AppLocalizationsEn().importRestoreWithPassphrase,
        'Restore existing wallet with passphrase');
  });
}
