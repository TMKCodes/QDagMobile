import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/bip39/bip39.dart' as bip39;
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/multisig/create_multisig_sheet.dart';
import 'package:quantumdag_mobile/multisig/multisig_sheet.dart';
import 'package:quantumdag_mobile/multisig/pskt_summary.dart';

import 'support/qdag_vectors.dart';

void main() {
  final cosigners = qdagMultisigList('cosigners');
  final keys = [for (final c in cosigners) c['extendedPublicKey'] as String];
  final testnetKeys = [
    for (final c in cosigners) c['testnetExtendedPublicKey'] as String,
  ];
  final wallet = MultiSigWallet(
    extendedPublicKeys: keys,
    minimumSignatures: 2,
    ecdsa: false,
  );
  final view = wallet.forNetwork(QdagNetwork.mainnet);

  List<String> parse(String text, {String? own}) => parseCosignerKeys(
        text,
        ownKey: own ?? keys[0],
        invalidKey: (key) => 'invalid $key',
        duplicateKey: 'duplicate',
      );

  group('cosigner keys', () {
    test('one per line, in any network\'s form, own key left out', () {
      expect(parse('${keys[1]}\n\n  ${testnetKeys[2]} \n${keys[0]}'),
          [keys[1], keys[2]]);
      expect(parse('${keys[1]}, ${keys[2]}'), [keys[1], keys[2]]);
    });

    test('bad and repeated keys are refused', () {
      expect(() => parse('kpubNotAKey'), throwsFormatException);
      expect(
          () => parse('${keys[1]}\n${testnetKeys[1]}'),
          throwsA(isA<FormatException>()
              .having((e) => e.message, 'message', 'duplicate')));
    });
  });

  group('a cosigner\'s transaction', () {
    final pskts = qdagMultisigList('pskts');
    PartiallySignedTransaction pskt(int i, String stage) =>
        PartiallySignedTransaction.deserialize(
            hexToBytes(pskts[i][stage] as String));

    test('belongs to the wallet whose keys its inputs name', () {
      expect(psktBelongsTo(pskt(0, 'unsigned'), view), isTrue);
      // The ECDSA vector names the same keys, which is the same wallet's
      // key set; a different key set or threshold is not.
      final other = MultiSigWallet(
        extendedPublicKeys: keys.sublist(0, 2),
        minimumSignatures: 1,
        ecdsa: false,
      ).forNetwork(QdagNetwork.mainnet);
      expect(psktBelongsTo(pskt(0, 'unsigned'), other), isFalse);
      final threshold1 = MultiSigWallet(
        extendedPublicKeys: keys,
        minimumSignatures: 1,
        ecdsa: false,
      ).forNetwork(QdagNetwork.mainnet);
      expect(psktBelongsTo(pskt(0, 'unsigned'), threshold1), isFalse);
    });

    test('summary: what it pays, the fee, and who has signed', () {
      // The vector pays 5 QDAG out and 1.99 QDAG change; both to the wallet's
      // m/0/0/0, so here only the change output is taken as the wallet's.
      final change = view.addressAt(cosigner: 0, keychain: 0, index: 0);
      bool isOwn(String address) => false;

      final unsigned = summarizePskt(pskt(0, 'unsigned'),
          wallet: view, cosigner: 0, isOwnAddress: isOwn);
      expect(unsigned.outputs, hasLength(2));
      expect(unsigned.outputs[1].isOwn, isFalse);
      expect(unsigned.outputs[1].address!.encoded, change.encoded);
      expect(unsigned.outputs[1].amount.raw, BigInt.from(199000000));
      expect(unsigned.sent.raw, BigInt.from(699000000));
      final withChange = summarizePskt(pskt(0, 'unsigned'),
          wallet: view,
          cosigner: 0,
          isOwnAddress: (address) => address == change.encoded);
      expect(withChange.outputs.every((o) => o.isOwn), isTrue);
      expect(withChange.sent.raw, BigInt.zero);
      // 3 + 4 QDAG in, 5 + 1.99 QDAG out.
      expect(unsigned.fee.raw, BigInt.from(1000000));
      expect(unsigned.requiredSignatures, 2);
      expect(unsigned.signatures, 0);
      expect(unsigned.signedByMe, isFalse);

      final byFirst = summarizePskt(pskt(0, 'signedBy0'),
          wallet: view,
          cosigner: view.cosignerIndexOf(keys[0]),
          isOwnAddress: isOwn);
      expect(byFirst.signatures, 1);
      expect(byFirst.signedByMe, isTrue);
      expect(byFirst.fullySigned, isFalse);

      final bySecond = summarizePskt(pskt(0, 'signedBy0'),
          wallet: view,
          cosigner: view.cosignerIndexOf(keys[1]),
          isOwnAddress: isOwn);
      expect(bySecond.signedByMe, isFalse);

      expect(
          summarizePskt(pskt(0, 'signedBy01'),
                  wallet: view, cosigner: 0, isOwnAddress: isOwn)
              .fullySigned,
          isTrue);
    });

    test('a multisig wallet\'s own key comes from the phrase', () {
      final seed = bip39.mnemonicToSeed(cosigners[1]['mnemonic'] as String);
      expect(
        view.cosignerIndexOf(multiSigExtendedPublicKeyFromSeed(seed,
            networkType: qdagMainnet)),
        view.sortedExtendedPublicKeys.indexOf(keys[1]),
      );
    });
  });
}
