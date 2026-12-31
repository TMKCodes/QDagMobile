import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/database/boxes.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/qdag/pq/mldsa_derivation.dart';
import 'package:quantumdag_mobile/wallet_address/address_forms.dart';
import 'package:quantumdag_mobile/wallet_address/mldsa_key_pool.dart';
import 'package:quantumdag_mobile/wallet_address/wallet_address.dart';
import 'package:quantumdag_mobile/wallet_address/wallet_address_notifier.dart';

import 'support/qdag_vectors.dart';

class _MemoryBox implements TypedBox<WalletAddress> {
  final entries = <String, WalletAddress>{};

  @override
  Map<String, WalletAddress> getAll() => Map.of(entries);

  @override
  Future<void> set(String key, WalletAddress value) async =>
      entries[key] = value;

  @override
  Future<void> setAll(Map<String, WalletAddress> values) async =>
      entries.addAll(values);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  final seed = hexToBytes(qdagVectors['bip39Seed']);

  group('qdagwallet single-sig addresses for the mnemonic', () {
    for (final v in qdagList('walletKeys')) {
      final ecdsa = v['ecdsa'] as bool;
      final (keychain, index) = (v['keychain'] as int, v['index'] as int);
      test('${ecdsa ? 'ECDSA' : 'Schnorr'} m/$keychain/$index', () {
        final type = ecdsa ? HdWalletType.ecdsa : HdWalletType.schnorr;
        final publicKey = HdWallet.forSeed(
          seed,
          type: type,
        ).derivePublicKey(typeIndex: keychain, index: index);
        expect(publicKey.hex, v['publicKey']);

        // The same key from the extended public key, as view-only and
        // address generation derive it.
        final hdPublicKey = HdWallet.hdPublicKeyFromSeed(
          seed,
          networkType: qdagMainnet,
        );
        final view = ecdsa
            ? HdWalletViewECDSA(hdPublicKey)
            : HdWalletViewSchnorr(hdPublicKey);
        expect(
          view.derivePublicKey(typeIndex: keychain, index: index).hex,
          v['publicKey'],
        );

        final addresses = (v['addresses'] as Map).cast<String, String>();
        for (final (name, prefix) in [
          ('quantumdag', AddressPrefix.qdag),
          ('quantumdagtest', AddressPrefix.qdagTest),
        ]) {
          for (final form in AddressForm.secp256k1Forms) {
            expect(
              secp256k1AddressFor(form, publicKey, prefix).encoded,
              addresses['${form.name}/$name'],
              reason: '${form.name}/$name',
            );
          }
        }
      });
    }
  });

  group('WalletAddressNotifier tracks every form', () {
    late MlDsaKeyPools pools;

    setUpAll(() async {
      pools = MlDsaKeyPools({
        for (final level in MlDsaLevel.values)
          level: await extendMlDsaKeyPool(
            level,
            MlDsaKeyPool.empty,
            seed,
            receiveCount: 32,
            changeCount: 32,
          ),
      });
    });

    Future<(WalletAddressNotifier, _MemoryBox)> build(
      AddressForm receiveForm, {
      Map<String, AddressForm> addressForms = const {},
      MlDsaKeyPools? mldsaPools,
      void Function(Map<String, AddressForm>)? onSave,
    }) async {
      final box = _MemoryBox();
      final notifier = WalletAddressNotifier(
        addressBox: box,
        addressGenerator: SchnorrAddressGenerator(
          hdPublicKey: HdWallet.hdPublicKeyFromSeed(
            seed,
            networkType: qdagMainnet,
          ),
          addressPrefix: AddressPrefix.qdag,
        ),
        addressNameCallback: (type, index) => '${type.name} $index',
        forms: AddressFormResolver(
          secp256k1Forms: true,
          mldsaPools: mldsaPools ?? pools,
        ),
        receiveForm: receiveForm,
        addressForms: addressForms,
        saveAddressForms: (forms) async => onSave?.call(forms),
      );
      await notifier.fillMissingAddresses();
      return (notifier, box);
    }

    test('every form of every index resolves to its path', () async {
      final (notifier, _) = await build(AddressForm.p2pk);
      final all = notifier.allAddresses.toSet();
      // 30 indexes per key chain (the buffer after the last used), nine forms.
      expect(all, hasLength(2 * 30 * 9));

      for (final form in AddressForm.values.where((f) => f.isMLDSA)) {
        if (form.isMLDSAMultiSig) continue;
        final mldsa = mldsaAddressFor(
          form,
          mldsaPublicKeyHash(form.mldsaLevel!, seed, typeIndex: 1, index: 7),
          AddressPrefix.qdag,
        );
        expect(all, contains(mldsa.encoded), reason: form.name);
        expect(notifier.pathOfAddress(mldsa.encoded), (
          type: AddressType.change,
          index: 7,
          form: form,
        ));
        expect(notifier.isMLDSAAddress(mldsa.encoded), isTrue);
      }

      final publicKey = HdWallet.forSeed(
        seed,
        type: HdWalletType.schnorr,
      ).derivePublicKey(typeIndex: 0, index: 3);
      final p2sh = secp256k1AddressFor(
        AddressForm.p2sh,
        publicKey,
        AddressPrefix.qdag,
      );
      expect(notifier.pathOfAddress(p2sh.encoded), (
        type: AddressType.receive,
        index: 3,
        form: AddressForm.p2sh,
      ));
      expect(notifier.isMLDSAAddress(p2sh.encoded), isFalse);
    });

    test('new addresses come in the receive form', () async {
      final (notifier, _) = await build(AddressForm.mldsa44P2pkh);
      final receive = notifier.receiveAddress;
      expect(receive.index, 0);
      expect(
        receive.address.encoded,
        qdagList('mldsaKeys').first['addresses']['mldsa44P2pkh/quantumdag'],
      );
      final change = await notifier.nextChangeAddress;
      expect(change.address.mldsaLevel, MlDsaLevel.mldsa44);
      for (final level in MlDsaLevel.values) {
        final ofLevel = notifier.mldsaChangeAddress(level)!;
        expect(ofLevel.mldsaLevel, level);
        final path = notifier.pathOfAddress(ofLevel.encoded)!;
        expect((path.type, path.index), (AddressType.change, change.index));
      }
    });

    test('works before the higher levels are derived', () async {
      final (notifier, _) = await build(
        AddressForm.mldsa44P2pkh,
        mldsaPools: MlDsaKeyPools({
          MlDsaLevel.mldsa44: pools[MlDsaLevel.mldsa44],
        }),
      );
      expect(notifier.allAddresses.toSet(), hasLength(2 * 30 * 5));
      expect(notifier.receiveAddress.address.mldsaLevel, MlDsaLevel.mldsa44);
      expect(notifier.mldsaChangeAddress(MlDsaLevel.mldsa44), isNotNull);
      expect(notifier.mldsaChangeAddress(MlDsaLevel.mldsa87), isNull);
    });

    test(
      'using a form marks the index used and stores only its P2PK address',
      () async {
        final (notifier, box) = await build(AddressForm.p2pk);
        final mldsa = mldsaAddressFor(
          AddressForm.mldsa44P2pkh,
          mldsaPublicKeyHash(MlDsaLevel.mldsa44, seed, typeIndex: 0, index: 2),
          AddressPrefix.qdag,
        );
        await notifier.markUsed([mldsa.encoded]);
        expect(notifier.lastUsedReceiveIndex, 2);

        final stored =
            box.entries[WalletAddress.keyForAddressAtIndex(
              2,
              type: AddressType.receive,
            )]!;
        expect(stored.used, isTrue);
        expect(stored.address.version, kAddressIdPubKey);

        await notifier.changeAddressName(
          notifier.getAddress(mldsa.encoded)!,
          'Savings',
        );
        final renamed =
            box.entries[WalletAddress.keyForAddressAtIndex(
              2,
              type: AddressType.receive,
            )]!;
        expect(renamed.name, 'Savings');
        expect(renamed.address.version, kAddressIdPubKey);
        expect(notifier.nameForAddress(mldsa.encoded), 'Savings');
      },
    );

    String receiveKey(int index) =>
        WalletAddress.keyForAddressAtIndex(index, type: AddressType.receive);

    test(
      'a new address comes in the chosen type, the shown one keeps its own',
      () async {
        Map<String, AddressForm>? saved;
        final (notifier, _) = await build(
          AddressForm.p2pk,
          onSave: (forms) => saved = forms,
        );
        final shown = notifier.receiveAddress;
        expect(shown.index, 0);

        await notifier.addNewReceiveAddress(AddressForm.mldsa44P2pkh);

        final addresses = notifier.receiveAddresses;
        expect(addresses.map((a) => a.index), [0, 1]);
        expect(addresses[0].encoded, shown.encoded);
        expect(notifier.formOf(addresses[0]), AddressForm.p2pk);
        expect(notifier.formOf(addresses[1]), AddressForm.mldsa44P2pkh);
        expect(notifier.receiveAddress.index, 1);
        expect(notifier.receiveAddress.address.mldsaLevel, MlDsaLevel.mldsa44);
        expect(saved, {
          receiveKey(0): AddressForm.p2pk,
          receiveKey(1): AddressForm.mldsa44P2pkh,
        });
      },
    );

    test('a new address can be of every ML-DSA level', () async {
      final (notifier, _) = await build(AddressForm.mldsa44P2pkh);
      for (final form in [
        AddressForm.mldsa65P2pkh,
        AddressForm.mldsa65P2sh,
        AddressForm.mldsa87P2pkh,
        AddressForm.mldsa87P2sh,
      ]) {
        await notifier.addNewReceiveAddress(form);
        final shown = notifier.receiveAddress;
        expect(notifier.formOf(shown), form);
        expect(
          shown.encoded,
          mldsaAddressFor(
            form,
            mldsaPublicKeyHash(
              form.mldsaLevel!,
              seed,
              typeIndex: 0,
              index: shown.index,
            ),
            AddressPrefix.qdag,
          ).encoded,
        );
      }
    });

    test('an address keeps the type it was first used in', () async {
      final (notifier, _) = await build(AddressForm.p2pk);
      final publicKey = HdWallet.forSeed(
        seed,
        type: HdWalletType.schnorr,
      ).derivePublicKey(typeIndex: 0, index: 1);
      final p2pkh = secp256k1AddressFor(
        AddressForm.p2pkh,
        publicKey,
        AddressPrefix.qdag,
      );
      await notifier.markUsed([p2pkh.encoded]);

      final used = notifier.receiveAddresses.firstWhere((a) => a.index == 1);
      expect(used.encoded, p2pkh.encoded);
      expect(notifier.formOf(used), AddressForm.p2pkh);
    });

    test('saved types are shown when the wallet opens again', () async {
      final (notifier, _) = await build(
        AddressForm.p2pk,
        addressForms: {receiveKey(0): AddressForm.p2sh},
      );
      expect(notifier.formOf(notifier.receiveAddress), AddressForm.p2sh);
    });

    test('forms are offered strongest first, secp256k1 last', () {
      final resolver = AddressFormResolver(
        secp256k1Forms: true,
        mldsaPools: pools,
      );
      expect(resolver.forms, [
        AddressForm.mldsa87P2pkh,
        AddressForm.mldsa87P2sh,
        AddressForm.mldsa65P2pkh,
        AddressForm.mldsa65P2sh,
        AddressForm.mldsa44P2pkh,
        AddressForm.mldsa44P2sh,
        AddressForm.p2pk,
        AddressForm.p2pkh,
        AddressForm.p2sh,
      ]);
    });

    MlDsaKeyPools firstKeys(int count) => MlDsaKeyPools({
      for (final level in MlDsaLevel.values)
        level: MlDsaKeyPool(
          receive: pools[level].receive.sublist(0, count),
          change: pools[level].change.sublist(0, count),
        ),
    });

    test('running out of ML-DSA keys never gives out a Schnorr address', () async {
      final (notifier, _) = await build(
        AddressForm.mldsa87P2pkh,
        mldsaPools: firstKeys(2),
      );
      for (final type in AddressType.values) {
        for (final index in [0, 1, 2]) {
          final address = type == AddressType.receive
              ? notifier.getReceiveAddressWithIndex(index)!
              : notifier.getChangeAddressWithIndex(index)!;
          await notifier.markUsed([address.encoded]);
        }
      }
      final receive = notifier.receiveAddress;
      expect(notifier.formOf(receive), AddressForm.mldsa87P2pkh);
      expect(receive.index, 1);
      final change = await notifier.nextChangeAddress;
      expect(notifier.formOf(change), AddressForm.mldsa87P2pkh);
      expect(change.index, 1);
      expect(
        notifier.mldsaChangeAddress(MlDsaLevel.mldsa87)!.encoded,
        change.encoded,
      );
      expect(notifier.receiveAddresses.map((a) => a.index), [0, 1, 2]);

      // Picking Schnorr still works, and gives a new address.
      await notifier.addNewReceiveAddress(AddressForm.p2pk);
      expect(notifier.receiveAddress.index, 3);
      expect(notifier.formOf(notifier.receiveAddress), AddressForm.p2pk);
      expect((await notifier.nextChangeAddress).encoded, change.encoded);
    });

    test('legacy wallets only have P2PK', () {
      const resolver = AddressFormResolver.p2pkOnly;
      expect(resolver.forms, [AddressForm.p2pk]);
    });
  });
}
