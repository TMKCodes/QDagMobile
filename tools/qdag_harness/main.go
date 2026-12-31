// Command qdag_harness checks QuantumDAG Mobile's transaction code against QDAG itself.
//
//	go run . vectors > ../../test/fixtures/qdag_vectors.json
//	go run . verify <cases.json>
//
// "vectors" emits addresses, scripts, sighashes, signature script sizes and masses computed by QDAG's
// own packages (util, txscript, consensushashing, txmass, libqdagwallet) for the fixed "abandon ... art"
// mnemonic. "verify" runs transactions signed by the app through QDAG's script engine, sigop count
// rule, mass calculator and mempool standardness rules, and verifies raw ML-DSA signatures with
// CIRCL. See README.md.
package main

import (
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"

	"github.com/cloudflare/circl/sign/mldsa/mldsa44"
	"github.com/cloudflare/circl/sign/mldsa/mldsa65"
	"github.com/cloudflare/circl/sign/mldsa/mldsa87"
	"github.com/tyler-smith/go-bip39"

	"github.com/QuantumDAG/QDAG/v2/cmd/qdagwallet/libqdagwallet"
	"github.com/QuantumDAG/QDAG/v2/cmd/qdagwallet/libqdagwallet/bip32"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/model/externalapi"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/consensushashing"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/mldsa"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/secp256k1"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/subnetworks"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/transactionid"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/txscript"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/utxo"
	"github.com/QuantumDAG/QDAG/v2/domain/dagconfig"
	"github.com/QuantumDAG/QDAG/v2/util"
	"github.com/QuantumDAG/QDAG/v2/util/txmass"
)

const mnemonic = "abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon " +
	"abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon art"

// Mempool standardness limits, from domain/miningmanager/mempool/check_transaction_standard.go.
const (
	maximumStandardTransactionMass     = 100_000
	maximumStandardSignatureScriptSize = 79985
	maxStandardP2SHSigOps              = 15
)

func main() {
	if len(os.Args) < 2 {
		fail("usage: qdag_harness vectors | mldsa-keys <44|65|87> | verify <cases.json> | multisig-vectors | pskt <cases.json>")
	}
	switch os.Args[1] {
	case "vectors":
		out, err := json.MarshalIndent(vectors(), "", "  ")
		check(err)
		fmt.Println(string(out))
	case "verify":
		if len(os.Args) != 3 {
			fail("usage: qdag_harness verify <cases.json>")
		}
		os.Exit(verify(os.Args[2]))
	case "multisig-vectors":
		out, err := json.MarshalIndent(multisigVectors(), "", "  ")
		check(err)
		fmt.Println(string(out))
	case "mldsa-keys":
		if len(os.Args) != 3 {
			fail("usage: qdag_harness mldsa-keys <44|65|87>")
		}
		mldsaKeys(parseLevel(os.Args[2]))
	case "mine":
		if len(os.Args) != 5 {
			fail("usage: qdag_harness mine <host:port> <address> <blocks>")
		}
		mine(os.Args[2], os.Args[3], os.Args[4])
	case "mldsa-import":
		if len(os.Args) != 4 {
			fail("usage: qdag_harness mldsa-import <44|65|87> <keys.json>")
		}
		os.Exit(mldsaImport(parseLevel(os.Args[2]), os.Args[3]))
	case "pskt":
		if len(os.Args) != 3 {
			fail("usage: qdag_harness pskt <cases.json>")
		}
		os.Exit(psktCheck(os.Args[2]))
	default:
		fail("unknown command " + os.Args[1])
	}
}

func parseLevel(number string) mldsa.Level {
	for _, level := range mldsa.Levels {
		if fmt.Sprint(level.Number()) == number {
			return level
		}
	}
	fail("unknown ML-DSA level " + number)
	return 0
}

// --- JSON transaction format shared with the Dart tests ---

type jsonUTXO struct {
	Amount          uint64 `json:"amount"`
	ScriptPublicKey string `json:"scriptPublicKey"`
	Version         uint16 `json:"version"`
}

type jsonInput struct {
	TxID            string   `json:"txId"`
	Index           uint32   `json:"index"`
	SignatureScript string   `json:"signatureScript"`
	Sequence        uint64   `json:"sequence"`
	SigOpCount      byte     `json:"sigOpCount"`
	UTXO            jsonUTXO `json:"utxo"`
}

type jsonOutput struct {
	Amount          uint64 `json:"amount"`
	ScriptPublicKey string `json:"scriptPublicKey"`
	Version         uint16 `json:"version"`
}

type jsonTx struct {
	Version      uint16       `json:"version"`
	Inputs       []jsonInput  `json:"inputs"`
	Outputs      []jsonOutput `json:"outputs"`
	LockTime     uint64       `json:"lockTime"`
	SubnetworkID string       `json:"subnetworkId"`
	Gas          uint64       `json:"gas"`
	Payload      string       `json:"payload"`
}

func (j *jsonTx) domain() *externalapi.DomainTransaction {
	subnetworkID, err := subnetworks.FromString(j.SubnetworkID)
	check(err)
	tx := &externalapi.DomainTransaction{
		Version:      j.Version,
		LockTime:     j.LockTime,
		SubnetworkID: *subnetworkID,
		Gas:          j.Gas,
		Payload:      unhex(j.Payload),
	}
	for _, in := range j.Inputs {
		txID, err := transactionid.FromString(in.TxID)
		check(err)
		tx.Inputs = append(tx.Inputs, &externalapi.DomainTransactionInput{
			PreviousOutpoint: externalapi.DomainOutpoint{TransactionID: *txID, Index: in.Index},
			SignatureScript:  unhex(in.SignatureScript),
			Sequence:         in.Sequence,
			SigOpCount:       in.SigOpCount,
			UTXOEntry: utxo.NewUTXOEntry(in.UTXO.Amount,
				&externalapi.ScriptPublicKey{Script: unhex(in.UTXO.ScriptPublicKey), Version: in.UTXO.Version}, false, 0),
		})
	}
	for _, out := range j.Outputs {
		tx.Outputs = append(tx.Outputs, &externalapi.DomainTransactionOutput{
			Value:           out.Amount,
			ScriptPublicKey: &externalapi.ScriptPublicKey{Script: unhex(out.ScriptPublicKey), Version: out.Version},
		})
	}
	return tx
}

func jsonFromDomain(tx *externalapi.DomainTransaction) jsonTx {
	j := jsonTx{
		Version:      tx.Version,
		LockTime:     tx.LockTime,
		SubnetworkID: hex.EncodeToString(tx.SubnetworkID[:]),
		Gas:          tx.Gas,
		Payload:      hex.EncodeToString(tx.Payload),
	}
	for _, in := range tx.Inputs {
		spk := in.UTXOEntry.ScriptPublicKey()
		j.Inputs = append(j.Inputs, jsonInput{
			TxID:            in.PreviousOutpoint.TransactionID.String(),
			Index:           in.PreviousOutpoint.Index,
			SignatureScript: hex.EncodeToString(in.SignatureScript),
			Sequence:        in.Sequence,
			SigOpCount:      in.SigOpCount,
			UTXO:            jsonUTXO{Amount: in.UTXOEntry.Amount(), ScriptPublicKey: hex.EncodeToString(spk.Script), Version: spk.Version},
		})
	}
	for _, out := range tx.Outputs {
		j.Outputs = append(j.Outputs, jsonOutput{
			Amount: out.Value, ScriptPublicKey: hex.EncodeToString(out.ScriptPublicKey.Script), Version: out.ScriptPublicKey.Version,
		})
	}
	return j
}

// --- vectors ---

type addressVector struct {
	Name            string `json:"name"`
	Prefix          string `json:"prefix"`
	Version         byte   `json:"version"`
	Payload         string `json:"payload"`
	Address         string `json:"address"`
	ScriptPublicKey string `json:"scriptPublicKey"`
}

type walletKeyVector struct {
	ECDSA     bool              `json:"ecdsa"`
	Keychain  uint32            `json:"keychain"`
	Index     uint32            `json:"index"`
	PublicKey string            `json:"publicKey"`
	Addresses map[string]string `json:"addresses"` // "<form>/<prefix>" -> address
}

type mldsaKeyVector struct {
	Level     int               `json:"level"`
	Path      string            `json:"path"`
	PublicKey string            `json:"publicKey"`
	PKHash    string            `json:"pkHash"`
	Redeem    string            `json:"redeemScript"`
	Addresses map[string]string `json:"addresses"`
}

type sighashVector struct {
	Type    string `json:"type"`
	Schnorr string `json:"schnorr"`
	ECDSA   string `json:"ecdsa"`
	MLDSA44 string `json:"mldsa44"`
	MLDSA65 string `json:"mldsa65"`
	MLDSA87 string `json:"mldsa87"`
	// SignatureScriptSize is the length of the signature script QDAG's wallet builds for the input.
	SignatureScriptSize int `json:"signatureScriptSize"`
	// RedeemScript is set for P2SH inputs.
	RedeemScript string `json:"redeemScript,omitempty"`
}

type deterministicSignature struct {
	Level     int    `json:"level"`
	Path      string `json:"path"`
	Message   string `json:"message"`
	Signature string `json:"signature"`
}

type vectorFile struct {
	Mnemonic   string            `json:"mnemonic"`
	BIP39Seed  string            `json:"bip39Seed"`
	Addresses  []addressVector   `json:"addresses"`
	WalletKeys []walletKeyVector `json:"walletKeys"`
	MLDSAKeys  []mldsaKeyVector  `json:"mldsaKeys"`
	UnsignedTx jsonTx            `json:"unsignedTx"`
	Sighashes  []sighashVector   `json:"sighashes"`
	// PayloadSighash is the first input's Schnorr sighash when the unsigned transaction is on the data
	// subnetwork with PayloadHex.
	PayloadHex         string                   `json:"payloadHex"`
	PayloadSighash     string                   `json:"payloadSighash"`
	SignedTx           jsonTx                   `json:"signedTx"`
	SignedTxMass       uint64                   `json:"signedTxMass"`
	SignedTxID         string                   `json:"signedTxId"`
	MLDSADeterministic []deterministicSignature `json:"mldsaDeterministicSignatures"`
}

var prefixes = []struct {
	name   string
	prefix util.Bech32Prefix
	params *dagconfig.Params
}{
	{"quantumdag", util.Bech32PrefixQuantumDAG, &dagconfig.MainnetParams},
	{"quantumdagtest", util.Bech32PrefixQuantumDAGTest, &dagconfig.TestnetParams},
	{"quantumdagdev", util.Bech32PrefixQuantumDAGDev, &dagconfig.DevnetParams},
	{"quantumdagsim", util.Bech32PrefixQuantumDAGSim, &dagconfig.SimnetParams},
}

type secpKey struct {
	private   *secp256k1.ECDSAPrivateKey
	schnorr   *secp256k1.SchnorrKeyPair
	pub33     []byte
	pub32     []byte
	extPubKey string
}

func deriveSecp(seed []byte, path string) secpKey {
	master, err := bip32.NewMasterWithPath(seed, bip32.QuantumDAGMainnetPrivate, "m/44'/111111'/0'")
	check(err)
	derived, err := master.DeriveFromPath(path)
	check(err)
	publicKey, err := derived.PublicKey()
	check(err)
	pub33, err := publicKey.Serialize()
	check(err)
	schnorrPublicKey, err := publicKey.ToSchnorr()
	check(err)
	pub32, err := schnorrPublicKey.Serialize()
	check(err)
	schnorr, err := derived.PrivateKey().ToSchnorr()
	check(err)
	return secpKey{private: derived.PrivateKey(), schnorr: schnorr, pub33: pub33[:], pub32: pub32[:]}
}

func deriveMLDSA(level mldsa.Level, path string) (mldsa.PublicKey, mldsa.PrivateKey) {
	pk, sk, err := libqdagwallet.MLDSAKeyFromMnemonic(level, mnemonic, path, false)
	check(err)
	return pk, sk
}

func payTo(address util.Address) []byte {
	spk, err := txscript.PayToAddrScript(address)
	check(err)
	return spk.Script
}

func vectors() vectorFile {
	seed := bip39.NewSeed(mnemonic, "")
	v := vectorFile{Mnemonic: mnemonic, BIP39Seed: hex.EncodeToString(seed)}

	key := deriveSecp(seed, "m/0/0")
	mldsaAddress := func(level mldsa.Level, prefix util.Bech32Prefix) func() (util.Address, error) {
		return func() (util.Address, error) {
			pk, _ := deriveMLDSA(level, "m/0/0")
			hash := util.HashBlake2b(pk.Bytes())
			switch level {
			case mldsa.Level65:
				return util.NewAddressPublicKeyHashMLDSA65FromHash(hash, prefix)
			case mldsa.Level87:
				return util.NewAddressPublicKeyHashMLDSA87FromHash(hash, prefix)
			default:
				return util.NewAddressPublicKeyHashMLDSA44FromHash(hash, prefix)
			}
		}
	}

	// Every address version for every network prefix, from fixed payloads.
	for _, p := range prefixes {
		p2pkhSchnorr, err := util.NewAddressPublicKeyHash(key.pub32, p.prefix)
		check(err)
		p2sh, err := util.NewAddressScriptHash(payTo(p2pkhSchnorr), p.prefix)
		check(err)
		addrs := []struct {
			name    string
			version byte
			address func() (util.Address, error)
		}{
			{"p2pk", 0x00, func() (util.Address, error) { return util.NewAddressPublicKey(key.pub32, p.prefix) }},
			{"p2pkECDSA", 0x01, func() (util.Address, error) { return util.NewAddressPublicKeyECDSA(key.pub33, p.prefix) }},
			{"p2pkh", 0x02, func() (util.Address, error) { return p2pkhSchnorr, nil }},
			{"p2pkhECDSA", 0x03, func() (util.Address, error) { return util.NewAddressPublicKeyHashECDSA(key.pub33, p.prefix) }},
			{"p2pkhMLDSA44", 0x04, mldsaAddress(mldsa.Level44, p.prefix)},
			{"p2pkhMLDSA65", 0x05, mldsaAddress(mldsa.Level65, p.prefix)},
			{"p2pkhMLDSA87", 0x06, mldsaAddress(mldsa.Level87, p.prefix)},
			{"p2sh", 0x08, func() (util.Address, error) { return p2sh, nil }},
		}
		for _, a := range addrs {
			address, err := a.address()
			check(err)
			encoded := address.EncodeAddress()
			decoded, err := util.DecodeAddress(encoded, p.prefix)
			check(err)
			if decoded.EncodeAddress() != encoded {
				fail("address round trip failed for " + encoded)
			}
			v.Addresses = append(v.Addresses, addressVector{
				Name: a.name, Prefix: p.name, Version: a.version,
				Payload: hex.EncodeToString(address.ScriptAddress()), Address: encoded,
				ScriptPublicKey: hex.EncodeToString(payTo(address)),
			})
		}
	}

	// qdagwallet's own single-sig addresses for the mnemonic.
	for _, ecdsa := range []bool{false, true} {
		for _, keychain := range []uint32{0, 1} {
			for _, index := range []uint32{0, 1} {
				path := fmt.Sprintf("m/%d/%d", keychain, index)
				k := deriveSecp(seed, path)
				pub := k.pub32
				if ecdsa {
					pub = k.pub33
				}
				wk := walletKeyVector{ECDSA: ecdsa, Keychain: keychain, Index: index, PublicKey: hex.EncodeToString(pub),
					Addresses: map[string]string{}}
				for _, p := range prefixes[:2] {
					xpub, err := libqdagwallet.MasterPublicKeyFromMnemonic(p.params, mnemonic, false)
					check(err)
					for form, t := range map[string]libqdagwallet.SingleSigAddressType{
						"p2pk": libqdagwallet.SingleSigAddressTypeP2PK, "p2pkh": libqdagwallet.SingleSigAddressTypeP2PKH,
						"p2sh": libqdagwallet.SingleSigAddressTypeP2SH,
					} {
						address, err := libqdagwallet.AddressWithSingleSigAddressType(p.params, []string{xpub}, 1, path, ecdsa, t)
						check(err)
						wk.Addresses[form+"/"+p.name] = address.EncodeAddress()
					}
				}
				v.WalletKeys = append(v.WalletKeys, wk)
			}
		}
	}

	// qdagwallet's ML-DSA keys and addresses for the mnemonic.
	for _, level := range mldsa.Levels {
		for _, path := range []string{"m/0/0", "m/0/1", "m/1/0", "m/1/1"} {
			pk, _ := deriveMLDSA(level, path)
			hash := util.HashBlake2b(pk.Bytes())
			redeem, err := libqdagwallet.MLDSASingleSigRedeemScript(level, hash)
			check(err)
			mk := mldsaKeyVector{Level: level.Number(), Path: path, PublicKey: hex.EncodeToString(pk.Bytes()), PKHash: hex.EncodeToString(hash),
				Redeem: hex.EncodeToString(redeem), Addresses: map[string]string{}}
			for _, p := range prefixes[:2] {
				p2pkh, err := libqdagwallet.MLDSAAddress(level, p.params, hash)
				check(err)
				p2sh, err := libqdagwallet.MLDSAScriptHashAddress(level, p.params, hash)
				check(err)
				mk.Addresses[fmt.Sprintf("mldsa%dP2pkh/%s", level.Number(), p.name)] = p2pkh.EncodeAddress()
				mk.Addresses[fmt.Sprintf("mldsa%dP2sh/%s", level.Number(), p.name)] = p2sh.EncodeAddress()
			}
			v.MLDSAKeys = append(v.MLDSAKeys, mk)
		}
	}

	unsigned, signed, sighashes := mixedTransaction(seed)
	v.UnsignedTx = jsonFromDomain(unsigned)
	v.SignedTx = jsonFromDomain(signed)
	v.Sighashes = sighashes
	withPayload := unsigned.Clone()
	withPayload.SubnetworkID = subnetworks.SubnetworkIDData
	withPayload.Payload = []byte(`{"note":"hello"}`)
	payloadSighash, err := consensushashing.CalculateSignatureHashSchnorr(withPayload, 0,
		consensushashing.SigHashAll, &consensushashing.SighashReusedValues{})
	check(err)
	v.PayloadHex = hex.EncodeToString(withPayload.Payload)
	v.PayloadSighash = payloadSighash.String()
	v.SignedTxMass = txmass.NewCalculator(1, 10, 1000).CalculateTransactionMass(signed)
	v.SignedTxID = consensushashing.TransactionID(signed).String()

	// CIRCL's deterministic (rnd = 0) signatures, which a FIPS 204 implementation must reproduce
	// byte for byte from the same key seed and message.
	for _, level := range mldsa.Levels {
		for i, path := range []string{"m/0/0", "m/1/1"} {
			_, sk := deriveMLDSA(level, path)
			message := unhex(sighashes[6+i%2].MLDSA44)
			signature := make([]byte, level.SignatureSize())
			switch key := sk.(type) {
			case *mldsa44.PrivateKey:
				check(mldsa44.SignTo(key, message, nil, false, signature))
			case *mldsa65.PrivateKey:
				check(mldsa65.SignTo(key, message, nil, false, signature))
			case *mldsa87.PrivateKey:
				check(mldsa87.SignTo(key, message, nil, false, signature))
			}
			v.MLDSADeterministic = append(v.MLDSADeterministic, deterministicSignature{
				Level: level.Number(), Path: path, Message: hex.EncodeToString(message), Signature: hex.EncodeToString(signature),
			})
		}
	}
	return v
}

// mixedTransaction builds a transaction spending one input of every single-sig type the app
// supports, signs it the way qdagwallet does, and checks it with QDAG's engine.
func mixedTransaction(seed []byte) (*externalapi.DomainTransaction, *externalapi.DomainTransaction, []sighashVector) {
	key := deriveSecp(seed, "m/0/0")

	p2pkhSchnorr, err := util.NewAddressPublicKeyHash(key.pub32, util.Bech32PrefixQuantumDAG)
	check(err)
	p2pkhECDSA, err := util.NewAddressPublicKeyHashECDSA(key.pub33, util.Bech32PrefixQuantumDAG)
	check(err)
	p2pkSchnorr, err := util.NewAddressPublicKey(key.pub32, util.Bech32PrefixQuantumDAG)
	check(err)
	p2pkECDSA, err := util.NewAddressPublicKeyECDSA(key.pub33, util.Bech32PrefixQuantumDAG)
	check(err)
	redeemSchnorr := payTo(p2pkhSchnorr)
	redeemECDSA := payTo(p2pkhECDSA)
	p2shScript := func(redeem []byte) []byte {
		s, err := txscript.PayToScriptHashScript(redeem)
		check(err)
		return s
	}

	type inputType struct {
		name   string
		spk    []byte
		redeem []byte
		mldsa  mldsa.PrivateKey
	}
	types := []inputType{
		{"p2pkSchnorr", payTo(p2pkSchnorr), nil, nil},
		{"p2pkEcdsa", payTo(p2pkECDSA), nil, nil},
		{"p2pkhSchnorr", payTo(p2pkhSchnorr), nil, nil},
		{"p2pkhEcdsa", payTo(p2pkhECDSA), nil, nil},
		{"p2shSchnorr", p2shScript(redeemSchnorr), redeemSchnorr, nil},
		{"p2shEcdsa", p2shScript(redeemECDSA), redeemECDSA, nil},
	}
	for _, level := range mldsa.Levels {
		pk, sk := deriveMLDSA(level, "m/0/0")
		redeem, err := libqdagwallet.MLDSASingleSigRedeemScript(level, util.HashBlake2b(pk.Bytes()))
		check(err)
		types = append(types,
			inputType{fmt.Sprintf("p2pkhMldsa%d", level.Number()), redeem, nil, sk},
			inputType{fmt.Sprintf("p2shMldsa%d", level.Number()), p2shScript(redeem), redeem, sk})
	}

	mldsaChange, _ := deriveMLDSA(mldsa.Level44, "m/1/0")
	changeAddress, err := util.NewAddressPublicKeyHashMLDSA44(mldsaChange.Bytes(), util.Bech32PrefixQuantumDAG)
	check(err)
	destination, err := util.NewAddressScriptHash(redeemSchnorr, util.Bech32PrefixQuantumDAG)
	check(err)

	tx := &externalapi.DomainTransaction{
		Version:      0,
		SubnetworkID: subnetworks.SubnetworkIDNative,
		Outputs: []*externalapi.DomainTransactionOutput{
			{Value: 150_000_000, ScriptPublicKey: &externalapi.ScriptPublicKey{Script: payTo(destination)}},
			{Value: 3_449_900_000, ScriptPublicKey: &externalapi.ScriptPublicKey{Script: payTo(changeAddress)}},
		},
	}
	for i, t := range types {
		var txIDBytes [externalapi.DomainHashSize]byte
		for b := range txIDBytes {
			txIDBytes[b] = byte(0x11 * (i + 1))
		}
		txID := externalapi.NewDomainTransactionIDFromByteArray(&txIDBytes)
		tx.Inputs = append(tx.Inputs, &externalapi.DomainTransactionInput{
			PreviousOutpoint: externalapi.DomainOutpoint{TransactionID: *txID, Index: uint32(i)},
			Sequence:         0,
			SigOpCount:       1,
			UTXOEntry: utxo.NewUTXOEntry(uint64(100_000_000*(i+1)),
				&externalapi.ScriptPublicKey{Script: t.spk}, false, 0),
		})
	}
	unsigned := tx.Clone()

	reused := &consensushashing.SighashReusedValues{}
	var vectors []sighashVector
	for i, t := range types {
		schnorr, err := consensushashing.CalculateSignatureHashSchnorr(tx, i, consensushashing.SigHashAll, reused)
		check(err)
		ecdsa, err := consensushashing.CalculateSignatureHashECDSA(tx, i, consensushashing.SigHashAll, reused)
		check(err)
		mldsaHashes := map[mldsa.Level]string{}
		for _, level := range mldsa.Levels {
			hash, err := consensushashing.CalculateSignatureHashMLDSA(level, tx, i, consensushashing.SigHashAll, reused)
			check(err)
			mldsaHashes[level] = hash.String()
		}

		builder := txscript.NewScriptBuilder()
		switch t.name {
		case "p2pkSchnorr", "p2pkhSchnorr", "p2shSchnorr":
			sig, err := txscript.RawTxInSignature(tx, i, consensushashing.SigHashAll, key.schnorr, reused)
			check(err)
			builder.AddData(sig)
			if t.name != "p2pkSchnorr" {
				builder.AddData(key.pub32)
			}
		case "p2pkEcdsa", "p2pkhEcdsa", "p2shEcdsa":
			sig, err := txscript.RawTxInSignatureECDSA(tx, i, consensushashing.SigHashAll, key.private, reused)
			check(err)
			builder.AddData(sig)
			if t.name != "p2pkEcdsa" {
				builder.AddData(key.pub33)
			}
		default:
			sig, err := txscript.RawTxInSignatureMLDSA(tx, i, consensushashing.SigHashAll, t.mldsa, reused)
			check(err)
			builder.AddFullData(sig).AddFullData(t.mldsa.Public().(mldsa.PublicKey).Bytes())
		}
		if t.redeem != nil {
			builder.AddData(t.redeem)
		}
		sigScript, err := builder.Script()
		check(err)
		tx.Inputs[i].SignatureScript = sigScript

		vectors = append(vectors, sighashVector{
			Type: t.name, Schnorr: schnorr.String(), ECDSA: ecdsa.String(),
			MLDSA44: mldsaHashes[mldsa.Level44], MLDSA65: mldsaHashes[mldsa.Level65], MLDSA87: mldsaHashes[mldsa.Level87],
			SignatureScriptSize: len(sigScript), RedeemScript: hex.EncodeToString(t.redeem),
		})
	}
	if results := validate(tx, true); !allValid(results) {
		out, _ := json.Marshal(results)
		fail("QDAG rejected its own reference transaction: " + string(out))
	}
	return unsigned, tx, vectors
}

// --- verify ---

type verifyCase struct {
	Name        string `json:"name"`
	ExpectValid bool   `json:"expectValid"`
	// MLDSAActive runs the engine with ScriptEnableMLDSA, as consensus does.
	MLDSAActive bool   `json:"mldsaActive"`
	Tx          jsonTx `json:"tx"`
}

type mldsaSignatureCase struct {
	Level     int    `json:"level"`
	PublicKey string `json:"publicKey"`
	Message   string `json:"message"`
	Signature string `json:"signature"`
}

type verifyFile struct {
	Cases           []verifyCase         `json:"cases"`
	MLDSASignatures []mldsaSignatureCase `json:"mldsaSignatures"`
}

type inputResult struct {
	Index int    `json:"index"`
	Error string `json:"error,omitempty"`
}

type caseResult struct {
	Name        string        `json:"name"`
	ExpectValid bool          `json:"expectValid"`
	Valid       bool          `json:"valid"`
	Mass        uint64        `json:"mass"`
	Inputs      []inputResult `json:"inputs"`
	Standard    []string      `json:"standardnessErrors,omitempty"`
}

func verify(path string) int {
	data, err := os.ReadFile(path)
	check(err)
	var file verifyFile
	check(json.Unmarshal(data, &file))

	exitCode := 0
	var results []caseResult
	for _, c := range file.Cases {
		tx := c.Tx.domain()
		inputs := validate(tx, c.MLDSAActive)
		standard := standardness(tx)
		r := caseResult{
			Name: c.Name, ExpectValid: c.ExpectValid, Inputs: inputs, Standard: standard,
			Mass:  txmass.NewCalculator(1, 10, 1000).CalculateTransactionMass(tx),
			Valid: allValid(inputs) && len(standard) == 0,
		}
		if r.Valid != c.ExpectValid {
			exitCode = 1
		}
		results = append(results, r)
	}

	var signatureResults []bool
	for _, s := range file.MLDSASignatures {
		pk, err := mldsa.ParsePublicKey(parseLevel(fmt.Sprint(s.Level)), unhex(s.PublicKey))
		ok := err == nil && mldsa.Verify(pk, unhex(s.Message), unhex(s.Signature))
		if !ok {
			exitCode = 1
		}
		signatureResults = append(signatureResults, ok)
	}

	out, err := json.MarshalIndent(map[string]any{"cases": results, "mldsaSignatures": signatureResults}, "", "  ")
	check(err)
	fmt.Println(string(out))
	return exitCode
}

// validate runs every input through QDAG's script engine and its SigOpCount consensus rule.
func validate(tx *externalapi.DomainTransaction, mldsaActive bool) []inputResult {
	flags := txscript.ScriptNoFlags
	if mldsaActive {
		flags |= txscript.ScriptEnableMLDSA
	}
	reused := &consensushashing.SighashReusedValues{}
	var results []inputResult
	for i, input := range tx.Inputs {
		r := inputResult{Index: i}
		spk := input.UTXOEntry.ScriptPublicKey()
		vm, err := txscript.NewEngine(spk, tx, i, flags, txscript.NewSigCache(10), txscript.NewSigCacheECDSA(10), nil, reused)
		if err == nil {
			err = vm.Execute()
		}
		if err != nil {
			r.Error = err.Error()
		} else if n := txscript.GetPreciseSigOpCountWithFlags(input.SignatureScript, spk, flags); n != int(input.SigOpCount) {
			r.Error = fmt.Sprintf("SigOpCount %d, actual %d", input.SigOpCount, n)
		}
		results = append(results, r)
	}
	return results
}

// standardness applies the mempool's standardness and relay fee rules.
func standardness(tx *externalapi.DomainTransaction) []string {
	var errs []string
	mass := txmass.NewCalculator(1, 10, 1000).CalculateTransactionMass(tx)
	if mass > maximumStandardTransactionMass {
		errs = append(errs, fmt.Sprintf("mass %d exceeds %d", mass, maximumStandardTransactionMass))
	}
	var in, out uint64
	for i, input := range tx.Inputs {
		in += input.UTXOEntry.Amount()
		if len(input.SignatureScript) > maximumStandardSignatureScriptSize {
			errs = append(errs, fmt.Sprintf("input %d: signature script of %d bytes", i, len(input.SignatureScript)))
		}
		if pushOnly, err := txscript.IsPushOnlyScript(input.SignatureScript); err != nil || !pushOnly {
			errs = append(errs, fmt.Sprintf("input %d: signature script is not push-only", i))
		}
		spk := input.UTXOEntry.ScriptPublicKey()
		if txscript.GetScriptClass(spk.Script) == txscript.ScriptHashTy &&
			txscript.GetPreciseSigOpCountWithFlags(input.SignatureScript, spk, txscript.ScriptEnableMLDSA) > maxStandardP2SHSigOps {
			errs = append(errs, fmt.Sprintf("input %d: too many P2SH sigops", i))
		}
	}
	for i, output := range tx.Outputs {
		out += output.Value
		if txscript.GetScriptClass(output.ScriptPublicKey.Script) == txscript.NonStandardTy {
			errs = append(errs, fmt.Sprintf("output %d: non-standard script", i))
		}
	}
	// The default minimum relay fee is 1000 sompi/kg, so the fee must be at least the mass.
	if in < out || in-out < mass {
		errs = append(errs, fmt.Sprintf("fee %d is below the minimum relay fee %d", int64(in)-int64(out), mass))
	}
	return errs
}

func allValid(results []inputResult) bool {
	for _, r := range results {
		if r.Error != "" {
			return false
		}
	}
	return true
}

func unhex(s string) []byte {
	b, err := hex.DecodeString(s)
	check(err)
	return b
}

func check(err error) {
	if err != nil {
		fail(err.Error())
	}
}

func fail(msg string) {
	fmt.Fprintln(os.Stderr, msg)
	os.Exit(2)
}
