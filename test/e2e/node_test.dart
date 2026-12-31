@Tags(['e2e'])
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/qdag/qdag.dart';
import 'package:quantumdag_mobile/utxos/utxos_providers.dart';

import '../support/qdag_vectors.dart';
import '../support/seed_signer.dart';

/// Sends and receives through a real node, with the code the app uses.
///
/// Needs a devnet node that skips proof of work, and tools/qdag_harness:
///
///   echo '{"skipProofOfWork": true}' > params.json
///   qdag --devnet --override-dag-params-file=params.json --utxoindex \
///     --nodnsseed --allow-submit-block-when-not-synced
///   QDAG_E2E_NODE=localhost:44416 QDAG_HARNESS=/path/to/qdag_harness \
///     flutter test test/e2e
///
/// To go through the web bridge as a browser does, start it as well and add
/// QDAG_E2E_BRIDGE=ws://localhost:8098/rpc/devnet:
///
///   go run -C bridge . -listen localhost:8098 -node devnet=localhost:44416
void main() {
  final node = Platform.environment['QDAG_E2E_NODE'];
  final bridge = Platform.environment['QDAG_E2E_BRIDGE'];
  final harness = Platform.environment['QDAG_HARNESS'];

  test('receive, send and read history in every address form', () async {
    final client = QdagClient.url(bridge ?? node!);
    addTearDown(client.close);
    expect((await client.getBlockDagInfo()).networkName, 'quantumdag-devnet');

    final seed = hexToBytes(qdagVectors['bip39Seed']);
    final prefix = addressPrefixForNetwork(QdagNetwork.devnet);
    final signer = SeedSigner(seed, HdWalletType.schnorr, prefix: prefix);
    // The secp256k1 forms of an ECDSA wallet of the same phrase.
    final ecdsa = SeedSigner(seed, HdWalletType.ecdsa, prefix: prefix);
    final service = WalletService(signer: signer, client: client);
    final ecdsaService = WalletService(signer: ecdsa, client: client);
    final main = signer.address(0, 0, AddressForm.mldsa44P2pkh);
    final change = signer.address(1, 0, AddressForm.mldsa44P2pkh);

    Future<void> mine(int blocks) async {
      final result = await Process.run(harness!, [
        'mine',
        node!,
        main.encoded,
        '$blocks',
      ]);
      expect(result.exitCode, 0, reason: '${result.stdout}${result.stderr}');
    }

    Future<List<Utxo>> spendable(Iterable<Address> addresses) async {
      final daaScore = (await client.getBlockDagInfo()).virtualDaaScore;
      final entries = await client
          .getUtxosByAddresses(addresses.map((address) => address.encoded));
      return entries
          .map(Utxo.fromRpc)
          .where((utxo) =>
              isUtxoOldEnough(utxo, BigInt.from(daaScore.toInt())))
          .toList();
    }

    final clock = Stopwatch()..start();
    if ((await spendable([main])).length < 20) {
      await mine(1300);
    }
    printOnFailure('mined in ${clock.elapsed}');

    final targets = {
      for (final form in [
        AddressForm.p2pk,
        AddressForm.p2pkh,
        AddressForm.p2sh,
        AddressForm.mldsa44P2sh,
        AddressForm.mldsa65P2pkh,
        AddressForm.mldsa65P2sh,
        AddressForm.mldsa87P2pkh,
        AddressForm.mldsa87P2sh,
      ])
        signer.address(0, 1, form): service,
      for (final form in [
        AddressForm.p2pk,
        AddressForm.p2pkh,
        AddressForm.p2sh,
      ])
        ecdsa.address(0, 1, form): ecdsaService,
    };

    Future<String> send(
      WalletService from,
      List<Utxo> utxos,
      Address to,
      BigInt amount,
      Address change,
    ) async {
      final sendTx = from.createSendTx(
        toAddress: to,
        amount: Amount.raw(amount),
        spendableUtxos: utxos,
        feePerInput: kFeePerInput,
        changeAddress: change,
      );
      return from.sendTransaction(sendTx.tx);
    }

    // From the quantum-safe address to every other form.
    final coin = BigInt.from(100000000);
    final sent = <Address, String>{};
    final available = await spendable([main]);
    for (final target in targets.keys) {
      final utxos = [available.removeLast()];
      sent[target] = await send(service, utxos, target, coin, change);
    }
    await mine(1100);

    final balances = await client
        .getBalancesByAddresses(targets.keys.map((address) => address.encoded));
    for (final balance in balances) {
      expect(balance.balance.toInt(), greaterThanOrEqualTo(coin.toInt()),
          reason: balance.address);
    }

    // And from every form back.
    final back = signer.address(0, 2, AddressForm.mldsa44P2pkh);
    final returned = <Address, String>{};
    for (final MapEntry(key: address, value: from) in targets.entries) {
      final signerOfForm = from.signer as SeedSigner;
      final half = coin ~/ BigInt.two;
      returned[address] = await send(
          from,
          await spendable([address]),
          back,
          half,
          signerOfForm.address(1, 1, AddressForm.p2pk));
    }
    await mine(20);

    // The node's history has it all, with the coins each one spent.
    clock.reset();
    final addresses = [
      for (final address in [...targets.keys, back]) address.encoded,
    ];
    final history = <String, ApiTransaction>{};
    var pages = 0;
    await for (final page in NodeHistory(client).walk(addresses)) {
      pages++;
      for (final tx in page) {
        history[tx.transactionId] = tx;
      }
    }
    // ignore: avoid_print
    print('history: ${history.length} transactions, $pages pages, '
        '${clock.elapsedMilliseconds} ms');
    for (final MapEntry(key: address, value: id) in returned.entries) {
      final tx = history[id];
      expect(tx?.isAccepted, isTrue, reason: '$address $id');
      expect(tx!.inputs.first.previousOutpointAddress, address.encoded);
      expect(tx.inputs.first.previousOutpointAmount, coin.toInt());
      expect(tx.blockTime, greaterThan(0));
    }
    for (final id in sent.values) {
      expect(history[id]?.isAccepted, isTrue);
      expect(history[id]!.inputs.first.previousOutpointAddress, main.encoded);
    }

    // Looking one up, as the details of a transaction do.
    final byId = await QdagApiNode(client).getTransactions(ids: sent.values);
    expect(byId.map((tx) => tx.transactionId).toSet(), sent.values.toSet());
  },
      skip: node == null || harness == null
          ? 'QDAG_E2E_NODE and QDAG_HARNESS are not set'
          : null,
      timeout: const Timeout(Duration(minutes: 5)));
}
