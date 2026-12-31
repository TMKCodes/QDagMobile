import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/database/boxes.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/wallet_address/address_forms.dart';
import 'package:quantumdag_mobile/wallet_address/multisig_address_notifier.dart';
import 'package:quantumdag_mobile/wallet_address/wallet_address.dart';
import 'package:quantumdag_mobile/wallet_signer/wallet_signer.dart';

import 'support/multisig_vectors.dart';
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
  final cosigners = qdagMultisigList('cosigners');
  final wallet = MultiSigWallet(
    extendedPublicKeys: [
      for (final c in cosigners) c['extendedPublicKey'] as String,
    ],
    minimumSignatures: qdagMultisigVectors['minimumSignatures'] as int,
    ecdsa: false,
    mldsaPools: vectorMldsaPools(),
  );
  final view = wallet.forNetwork(QdagNetwork.mainnet);

  String vectorAddress(int c, int k, int i) =>
      qdagMultisigList('addresses').firstWhere(
            (v) =>
                v['ecdsa'] == false &&
                v['cosigner'] == c &&
                v['keychain'] == k &&
                v['index'] == i,
          )['address']
          as String;

  Future<MultiSigAddressNotifier> build(
    int cosigner, {
    Map<int, List<int>> foreignLastUsed = const {},
    void Function(Map<int, List<int>>)? onSave,
  }) async {
    final notifier = MultiSigAddressNotifier(
      addressBox: _MemoryBox(),
      addressGenerator: MultiSigAddressGenerator(
        wallet: view,
        cosigner: cosigner,
      ),
      addressNameCallback: (type, index) => '${type.name} $index',
      wallet: view,
      cosigner: cosigner,
      forms: MultiSigFormResolver(view),
      receiveForm: AddressForm.multisig,
      foreignLastUsed: foreignLastUsed,
      saveForeignLastUsed: (lastUsed) async => onSave?.call(lastUsed),
    );
    await notifier.fillMissingAddresses();
    return notifier;
  }

  test(
    'receive addresses are this cosigner\'s direct multisig addresses',
    () async {
      final notifier = await build(1);
      expect(notifier.receiveAddress.encoded, vectorAddress(1, 0, 0));
      expect(
        (await notifier.nextChangeAddress).encoded,
        vectorAddress(1, 1, 0),
      );
      expect(notifier.formOf(notifier.receiveAddress), AddressForm.multisig);
    },
  );

  test('ML-DSA-87 multisig is offered first, secp256k1 multisig last', () {
    expect(MultiSigFormResolver(view).forms, [
      AddressForm.mldsa87Multisig,
      AddressForm.mldsa65Multisig,
      AddressForm.mldsa44Multisig,
      AddressForm.multisig,
    ]);
  });

  test(
    'every cosigner\'s addresses are watched and map to their paths',
    () async {
      final notifier = await build(1);
      final all = notifier.allAddresses.toSet();
      for (final c in [0, 1, 2]) {
        for (final k in [0, 1]) {
          for (final i in [0, 1, 7]) {
            final address = vectorAddress(c, k, i);
            expect(all, contains(address), reason: 'm/$c/$k/$i');
            final coin = notifier.coinOf(address)!;
            expect(coin.derivationPath, 'm/$c/$k/$i');
            expect(coin.redeemScript, isNull);
            expect(notifier.isForeignAddress(address), c != 1);
          }
        }
      }
      // Own paths, 30 of each chain; the other two cosigners' too.
      expect(
        all.where((a) => Address.decodeAddress(a).isMultiSig),
        hasLength(3 * 2 * 30),
      );
    },
  );

  test('a cosigner\'s use extends how far its addresses are watched', () async {
    Map<int, List<int>>? saved;
    final notifier = await build(1, onSave: (lastUsed) => saved = lastUsed);
    final far = view.addressAt(cosigner: 2, keychain: 0, index: 29).encoded;
    final beyond = view.addressAt(cosigner: 2, keychain: 0, index: 45).encoded;
    expect(notifier.allAddresses, isNot(contains(beyond)));

    await notifier.markUsed([far]);
    expect(saved, {
      2: [29, -1],
    });
    expect(notifier.allAddresses, contains(beyond));
    expect(notifier.activeAddresses, contains(far));
    // Another cosigner's coins don't use up this wallet's own addresses.
    expect(notifier.lastUsedReceiveIndex, -1);
    expect(notifier.getAddress(far), isNull);

    final reopened = await build(1, foreignLastUsed: saved!);
    expect(reopened.allAddresses, contains(beyond));
  });

  test(
    'ML-DSA multisig coins of every level carry their redeem script',
    () async {
      final notifier = await build(0);
      for (final v in qdagMultisigList('mldsaAddresses')) {
        final (k, i) = (v['keychain'] as int, v['index'] as int);
        final address = v['address'] as String;
        expect(notifier.allAddresses, contains(address));
        final coin = notifier.coinOf(address)!;
        expect(coin.derivationPath, 'm/$k/$i');
        expect(coin.redeemScript!.hex, v['redeemScript']);
        expect(notifier.isMLDSAAddress(address), isTrue);
      }
    },
  );

  test('the multisig signer sizes inputs for m signatures of n', () async {
    final notifier = await build(0);
    final signer = MultiSigSigner(notifier);
    final direct = signer.spendTypeForAddress(
      Address.decodeAddress(vectorAddress(2, 1, 7)),
    )!;
    expect(direct.sigOpCount, 3);
    expect(direct.signatureScriptSize, 2 * 66);
    for (final v in qdagMultisigList('mldsaAddresses')) {
      final mldsa = signer.spendTypeForAddress(
        Address.decodeAddress(v['address'] as String),
      )!;
      expect(mldsa.scheme, SignatureScheme.mldsa(vectorLevel(v)));
      expect(mldsa.sigOpCount, 3);
    }
    expect(
      await signer.canSignForAddress(
        Address.decodeAddress(vectorAddress(0, 0, 0)),
      ),
      isFalse,
    );
  });
}
