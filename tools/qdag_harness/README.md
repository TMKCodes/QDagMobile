# QDAG reference harness

A small Go program that checks the app's address, script, sighash, mass and signing code against
QDAG itself, rather than against a re-implementation.

It builds QDAG from a sibling checkout (`go.mod` has `replace github.com/QuantumDAG/QDAG/v2 =>
../../../QuantumDAG`), so the layout must be:

```
Repositories/
  QuantumDAG/
  GDagMobile/
```

## Commands

```sh
cd tools/qdag_harness

# Regenerate the pinned vectors the Dart tests read.
go run . vectors > ../../test/fixtures/qdag_vectors.json
go run . multisig-vectors > ../../test/fixtures/qdag_multisig_vectors.json
for level in 44 65 87; do
  go run . mldsa-keys $level > ../../test/fixtures/mldsa${level}_abandon_art.txt
done

# Verify transactions signed by the app (written by test/signing_test.dart).
go run . verify ../../build/qdag_harness/cases.json
```

`vectors` emits, for the mnemonic `abandon ×23 art` with an empty BIP39 passphrase:

- every address version (0x00-0x06, 0x08) for every network prefix, with its script public key
- qdagwallet's own P2PK/P2PKH/P2SH addresses (Schnorr and ECDSA) and P2PKH/P2SH addresses of ML-DSA-44,
  65 and 87, with the full ML-DSA public keys
- a transaction spending one input of each of the twelve single-sig types, with QDAG's Schnorr,
  ECDSA and ML-DSA sighashes for every input, the signed transaction qdagwallet's code builds, its
  signature script sizes and its mass
- CIRCL's deterministic ML-DSA signatures, which a FIPS 204 implementation must reproduce byte
  for byte

`verify` runs each case through QDAG's script engine (with `ScriptEnableMLDSA` when the case asks
for it), the consensus SigOpCount rule, the mass calculator and the mempool standardness and relay
fee rules, and checks raw ML-DSA signatures with CIRCL. It exits non-zero when a case's result
differs from its `expectValid`.

`flutter test test/signing_test.dart` runs `verify` automatically when `go` is on `PATH` and
`../QuantumDAG` exists, and skips that step otherwise.
