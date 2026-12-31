package main

// Multisig vectors and partially signed transaction checks, from libqdagwallet's own multisig code:
// keypair.go (Address, cosigner paths), mldsa.go (ML-DSA multisig keys and redeem scripts),
// transaction.go (CreateUnsignedTransaction, ExtractTransaction) and sign.go (Sign).

import (
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"
	"sort"

	"github.com/QuantumDAG/QDAG/v2/cmd/qdagwallet/keys"
	"github.com/QuantumDAG/QDAG/v2/cmd/qdagwallet/libqdagwallet"
	"github.com/QuantumDAG/QDAG/v2/cmd/qdagwallet/libqdagwallet/bip32"
	"github.com/QuantumDAG/QDAG/v2/cmd/qdagwallet/libqdagwallet/serialization"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/model/externalapi"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/mldsa"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/transactionid"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/utxo"
	"github.com/QuantumDAG/QDAG/v2/domain/dagconfig"
	"github.com/QuantumDAG/QDAG/v2/util"
	"github.com/QuantumDAG/QDAG/v2/util/txmass"
)

// The cosigners of the vector wallets: the fixed mnemonic and two BIP39 reference mnemonics.
var cosignerMnemonics = []string{
	mnemonic,
	"legal winner thank year wave sausage worth useful legal winner thank yellow",
	"letter advice cage absurd amount doctor acoustic avoid letter advice cage above",
}

const multisigMinimumSignatures = 2

type multisigCosigner struct {
	Mnemonic             string `json:"mnemonic"`
	ExtendedPublicKey    string `json:"extendedPublicKey"`
	TestnetExtendedKey   string `json:"testnetExtendedPublicKey"`
	SingleSigExtendedKey string `json:"singleSigExtendedPublicKey"`
	// The key hashes by ML-DSA level number: 44, 65 and 87.
	MLDSAExternalHashes map[int][]string `json:"mldsaExternalHashes"`
	MLDSAInternalHashes map[int][]string `json:"mldsaInternalHashes"`
}

type multisigAddress struct {
	Ecdsa           bool   `json:"ecdsa"`
	Cosigner        uint32 `json:"cosigner"`
	Keychain        uint32 `json:"keychain"`
	Index           uint32 `json:"index"`
	Address         string `json:"address"`
	TestnetAddress  string `json:"testnetAddress"`
	ScriptPublicKey string `json:"scriptPublicKey"`
	// DerivedExtendedPublicKeys are the pair keys CreateUnsignedTransaction gives an input at this
	// path, in sorted cosigner order.
	DerivedExtendedPublicKeys []string `json:"derivedExtendedPublicKeys"`
}

type mldsaMultisigAddress struct {
	Level           int    `json:"level"`
	Keychain        uint32 `json:"keychain"`
	Index           uint32 `json:"index"`
	RedeemScript    string `json:"redeemScript"`
	Address         string `json:"address"`
	ScriptPublicKey string `json:"scriptPublicKey"`
}

type psktVector struct {
	Name     string `json:"name"`
	Ecdsa    bool   `json:"ecdsa"`
	MLDSA    int    `json:"mldsa"` // the level number, 0 for secp256k1
	Unsigned string `json:"unsigned"`
	// SignedBy0 and SignedBy01 are Unsigned after libqdagwallet.Sign with cosigner mnemonic 0, then 1.
	SignedBy0  string `json:"signedBy0"`
	SignedBy01 string `json:"signedBy01"`
	Extracted  jsonTx `json:"extracted"`
	Mass       uint64 `json:"mass"`
	Valid      bool   `json:"valid"`
}

type multisigVectorFile struct {
	MinimumSignatures  uint32                 `json:"minimumSignatures"`
	Cosigners          []multisigCosigner     `json:"cosigners"`
	SortedExtendedKeys []string               `json:"sortedExtendedPublicKeys"`
	Addresses          []multisigAddress      `json:"addresses"`
	MLDSAAddresses     []mldsaMultisigAddress `json:"mldsaAddresses"`
	MLDSAKeyFiles      map[int]string         `json:"mldsaKeyFiles"`
	PSKTs              []psktVector           `json:"pskts"`
}

func sortedCopy(keys []string) []string {
	sorted := append([]string(nil), keys...)
	sort.Strings(sorted)
	return sorted
}

func hexes(values [][]byte) []string {
	out := make([]string, len(values))
	for i, v := range values {
		out[i] = hex.EncodeToString(v)
	}
	return out
}

func multisigVectors() multisigVectorFile {
	params := &dagconfig.MainnetParams
	file := multisigVectorFile{MinimumSignatures: multisigMinimumSignatures}

	var extendedPublicKeys []string
	for _, m := range cosignerMnemonics {
		xpub, err := libqdagwallet.MasterPublicKeyFromMnemonic(params, m, true)
		check(err)
		testnetXpub, err := libqdagwallet.MasterPublicKeyFromMnemonic(&dagconfig.TestnetParams, m, true)
		check(err)
		singleSig, err := libqdagwallet.MasterPublicKeyFromMnemonic(params, m, false)
		check(err)
		external, internal := map[int][]string{}, map[int][]string{}
		for _, level := range mldsa.Levels {
			hashes, err := libqdagwallet.MLDSAPublicKeyHashes(level, m, libqdagwallet.ExternalKeychain, 0, 3, true)
			check(err)
			external[level.Number()] = hexes(hashes)
			hashes, err = libqdagwallet.MLDSAPublicKeyHashes(level, m, libqdagwallet.InternalKeychain, 0, 3, true)
			check(err)
			internal[level.Number()] = hexes(hashes)
		}
		file.Cosigners = append(file.Cosigners, multisigCosigner{
			Mnemonic: m, ExtendedPublicKey: xpub, TestnetExtendedKey: testnetXpub,
			SingleSigExtendedKey: singleSig,
			MLDSAExternalHashes:  external, MLDSAInternalHashes: internal,
		})
		extendedPublicKeys = append(extendedPublicKeys, xpub)
	}
	sorted := sortedCopy(extendedPublicKeys)
	file.SortedExtendedKeys = sorted

	var testnetKeys []string
	for _, c := range file.Cosigners {
		testnetKeys = append(testnetKeys, c.TestnetExtendedKey)
	}

	for _, ecdsa := range []bool{false, true} {
		for cosigner := uint32(0); cosigner < 3; cosigner++ {
			for _, keychain := range []uint32{0, 1} {
				for _, index := range []uint32{0, 1, 7} {
					path := fmt.Sprintf("m/%d/%d/%d", cosigner, keychain, index)
					address, err := libqdagwallet.Address(params, sortedCopy(extendedPublicKeys), multisigMinimumSignatures, path, ecdsa)
					check(err)
					testnetAddress, err := libqdagwallet.Address(&dagconfig.TestnetParams, sortedCopy(testnetKeys), multisigMinimumSignatures, path, ecdsa)
					check(err)
					var derived []string
					for _, xpub := range sorted {
						key, err := bip32.DeserializeExtendedKey(xpub)
						check(err)
						child, err := key.DeriveFromPath(path)
						check(err)
						derived = append(derived, child.String())
					}
					file.Addresses = append(file.Addresses, multisigAddress{
						Ecdsa: ecdsa, Cosigner: cosigner, Keychain: keychain, Index: index,
						Address: address.String(), TestnetAddress: testnetAddress.String(),
						ScriptPublicKey: hex.EncodeToString(payTo(address)), DerivedExtendedPublicKeys: derived,
					})
				}
			}
		}
	}

	for _, level := range mldsa.Levels {
		for _, path := range [][2]uint32{{0, 0}, {0, 2}, {1, 1}} {
			redeemScript := mldsaMultisigRedeemScript(level, file.Cosigners, extendedPublicKeys, path[0], path[1])
			address, err := libqdagwallet.MLDSAMultiSigAddress(params, redeemScript)
			check(err)
			file.MLDSAAddresses = append(file.MLDSAAddresses, mldsaMultisigAddress{
				Level: level.Number(), Keychain: path[0], Index: path[1], RedeemScript: hex.EncodeToString(redeemScript),
				Address: address.String(), ScriptPublicKey: hex.EncodeToString(payTo(address)),
			})
		}
	}

	file.MLDSAKeyFiles = map[int]string{}
	file.PSKTs = []psktVector{
		psktExample("schnorr", false, nil, file, extendedPublicKeys),
		psktExample("ecdsa", true, nil, file, extendedPublicKeys),
	}
	for _, level := range mldsa.Levels {
		file.MLDSAKeyFiles[level.Number()] = mldsaKeyFile(level, file, extendedPublicKeys)
		file.PSKTs = append(file.PSKTs,
			psktExample(fmt.Sprintf("mldsa%d", level.Number()), false, &level, file, extendedPublicKeys))
	}
	return file
}

func mldsaMultisigRedeemScript(level mldsa.Level, cosigners []multisigCosigner, extendedPublicKeys []string, keychain, index uint32) []byte {
	hashes := map[string][]byte{}
	for i, c := range cosigners {
		pool := c.MLDSAExternalHashes[level.Number()]
		if keychain == 1 {
			pool = c.MLDSAInternalHashes[level.Number()]
		}
		hashes[extendedPublicKeys[i]] = unhex(pool[index])
	}
	redeemScript, err := libqdagwallet.MLDSAMultiSigRedeemScript(level, hashes, multisigMinimumSignatures)
	check(err)
	return redeemScript
}

// psktExample spends two coins of the 2-of-3 wallet - one at cosigner 0's and one at cosigner 1's
// addresses, or two multisig coins of an ML-DSA level - to an outside address and a change address, as
// qdagwallet's daemon would, and has cosigners 0 and 1 sign it.
func psktExample(name string, ecdsa bool, level *mldsa.Level, file multisigVectorFile, extendedPublicKeys []string) psktVector {
	params := &dagconfig.MainnetParams
	type coin struct {
		path         string
		address      util.Address
		redeemScript []byte
		amount       uint64
	}
	var coins []coin
	if level != nil {
		for i, path := range [][2]uint32{{0, 0}, {1, 1}} {
			redeemScript := mldsaMultisigRedeemScript(*level, file.Cosigners, extendedPublicKeys, path[0], path[1])
			address, err := libqdagwallet.MLDSAMultiSigAddress(params, redeemScript)
			check(err)
			coins = append(coins, coin{fmt.Sprintf("m/%d/%d", path[0], path[1]), address, redeemScript, uint64(3+i) * 100_000_000})
		}
	} else {
		for i, path := range []string{"m/0/0/0", "m/1/1/7"} {
			address, err := libqdagwallet.Address(params, sortedCopy(extendedPublicKeys), multisigMinimumSignatures, path, ecdsa)
			check(err)
			coins = append(coins, coin{path, address, nil, uint64(3+i) * 100_000_000})
		}
	}

	var utxos []*libqdagwallet.UTXO
	for i, c := range coins {
		txID, err := transactionid.FromString(fmt.Sprintf("%064x", 0xabc0+i))
		check(err)
		utxos = append(utxos, &libqdagwallet.UTXO{
			Outpoint:       &externalapi.DomainOutpoint{TransactionID: *txID, Index: uint32(i)},
			UTXOEntry:      utxo.NewUTXOEntry(c.amount, &externalapi.ScriptPublicKey{Script: payTo(c.address), Version: 0}, false, 100),
			DerivationPath: c.path,
			RedeemScript:   c.redeemScript,
		})
	}

	destination, err := util.DecodeAddress(file.Addresses[0].Address, params.Prefix)
	check(err)
	payments := []*libqdagwallet.Payment{
		{Address: destination, Amount: 500_000_000},
		{Address: coins[0].address, Amount: 199_000_000},
	}
	unsigned, err := libqdagwallet.CreateUnsignedTransaction(sortedCopy(extendedPublicKeys), multisigMinimumSignatures, payments, utxos, nil)
	check(err)
	signedBy0, err := libqdagwallet.Sign(params, []string{cosignerMnemonics[0]}, unsigned, ecdsa)
	check(err)
	signedBy01, err := libqdagwallet.Sign(params, []string{cosignerMnemonics[1]}, signedBy0, ecdsa)
	check(err)

	result := checkPSKT(signedBy01, ecdsa, level != nil)
	number := 0
	if level != nil {
		number = level.Number()
	}
	return psktVector{
		Name: name, Ecdsa: ecdsa, MLDSA: number,
		Unsigned: hex.EncodeToString(unsigned), SignedBy0: hex.EncodeToString(signedBy0),
		SignedBy01: hex.EncodeToString(signedBy01),
		Extracted:  result.Tx, Mass: result.Mass, Valid: result.Valid,
	}
}

type psktResult struct {
	Name        string        `json:"name"`
	Signed      string        `json:"signed"`
	FullySigned bool          `json:"fullySigned"`
	Tx          jsonTx        `json:"tx"`
	Mass        uint64        `json:"mass"`
	Valid       bool          `json:"valid"`
	Inputs      []inputResult `json:"inputs"`
	Standard    []string      `json:"standardnessErrors,omitempty"`
	Error       string        `json:"error,omitempty"`
}

// checkPSKT extracts a fully signed transaction the way qdagwallet broadcast does and runs it through
// the script engine, sigop count rule, mass calculator and standardness rules.
func checkPSKT(psktBytes []byte, ecdsa, mldsaActive bool) psktResult {
	var r psktResult
	fully, err := libqdagwallet.IsTransactionFullySigned(psktBytes)
	if err != nil {
		r.Error = err.Error()
		return r
	}
	r.FullySigned = fully
	if !fully {
		return r
	}
	pskt, err := serialization.DeserializePartiallySignedTransaction(psktBytes)
	check(err)
	tx, err := libqdagwallet.ExtractTransaction(psktBytes, ecdsa)
	if err != nil {
		r.Error = err.Error()
		return r
	}
	for i, input := range pskt.PartiallySignedInputs {
		tx.Inputs[i].UTXOEntry = utxo.NewUTXOEntry(input.PrevOutput.Value, input.PrevOutput.ScriptPublicKey, false, 100)
	}
	r.Tx = jsonFromDomain(tx)
	r.Inputs = validate(tx, mldsaActive)
	r.Standard = standardness(tx)
	r.Mass = txmass.NewCalculator(1, 10, 1000).CalculateTransactionMass(tx)
	r.Valid = allValid(r.Inputs) && len(r.Standard) == 0
	return r
}

type psktCase struct {
	Name string `json:"name"`
	// PSKT is a partially signed transaction the app created and signed, hex encoded.
	PSKT string `json:"pskt"`
	// SignWith lists the cosigner mnemonics (indexes into cosignerMnemonics) libqdagwallet signs it with.
	SignWith    []int `json:"signWith"`
	Ecdsa       bool  `json:"ecdsa"`
	MLDSAActive bool  `json:"mldsaActive"`
}

// psktCheck signs the app's partially signed transactions with libqdagwallet, then extracts and
// validates them. It exits 1 if any case is not fully signed and valid.
func psktCheck(path string) int {
	data, err := os.ReadFile(path)
	check(err)
	var cases struct {
		Cases []psktCase `json:"cases"`
	}
	check(json.Unmarshal(data, &cases))

	exitCode := 0
	var results []psktResult
	for _, c := range cases.Cases {
		pskt := unhex(c.PSKT)
		var err error
		for _, i := range c.SignWith {
			pskt, err = libqdagwallet.Sign(&dagconfig.MainnetParams, []string{cosignerMnemonics[i]}, pskt, c.Ecdsa)
			if err != nil {
				break
			}
		}
		r := psktResult{Name: c.Name}
		if err != nil {
			r.Error = err.Error()
		} else {
			r = checkPSKT(pskt, c.Ecdsa, c.MLDSAActive)
			r.Name = c.Name
			r.Signed = hex.EncodeToString(pskt)
		}
		if !r.Valid {
			exitCode = 1
		}
		results = append(results, r)
	}
	out, err := json.MarshalIndent(map[string]any{"cases": results}, "", "  ")
	check(err)
	fmt.Println(string(out))
	return exitCode
}

// mldsaKeyFile writes the vector wallet's cosigner key file of level with qdagwallet's own
// export-mldsa<level>-keys code and returns it.
func mldsaKeyFile(level mldsa.Level, file multisigVectorFile, extendedPublicKeys []string) string {
	keysFile := &keys.File{ExtendedPublicKeys: sortedCopy(extendedPublicKeys), MinimumSignatures: multisigMinimumSignatures}
	pools := map[string]*keys.MLDSAKeyPool{}
	for i, c := range file.Cosigners {
		pool := &keys.MLDSAKeyPool{}
		for _, h := range c.MLDSAExternalHashes[level.Number()] {
			pool.ExternalPublicKeyHashes = append(pool.ExternalPublicKeyHashes, unhex(h))
		}
		for _, h := range c.MLDSAInternalHashes[level.Number()] {
			pool.InternalPublicKeyHashes = append(pool.InternalPublicKeyHashes, unhex(h))
		}
		pools[extendedPublicKeys[i]] = pool
	}
	keysFile.SetMLDSACosigners(level, pools)
	path := os.TempDir() + "/qdag_harness_mldsa_keys.json"
	_, err := keysFile.ExportMLDSACosigners(level, &dagconfig.MainnetParams, path)
	check(err)
	data, err := os.ReadFile(path)
	check(err)
	return string(data)
}

// mldsaImport imports an ML-DSA cosigner key file the app exported into the vector wallet with
// qdagwallet's import-mldsa<level>-keys code, and prints each cosigner's imported hashes.
func mldsaImport(level mldsa.Level, path string) int {
	var extendedPublicKeys []string
	for _, m := range cosignerMnemonics {
		xpub, err := libqdagwallet.MasterPublicKeyFromMnemonic(&dagconfig.MainnetParams, m, true)
		check(err)
		extendedPublicKeys = append(extendedPublicKeys, xpub)
	}
	keysFile := &keys.File{ExtendedPublicKeys: sortedCopy(extendedPublicKeys), MinimumSignatures: multisigMinimumSignatures}
	added, err := keysFile.ImportMLDSACosigners(level, &dagconfig.MainnetParams, path)
	if err != nil {
		fmt.Println(err)
		return 1
	}
	imported := map[string]map[string][]string{}
	for key, pool := range keysFile.MLDSACosigners(level) {
		imported[key] = map[string][]string{
			"external": hexes(pool.ExternalPublicKeyHashes),
			"internal": hexes(pool.InternalPublicKeyHashes),
		}
	}
	out, err := json.MarshalIndent(map[string]any{"added": added, "cosigners": imported}, "", "  ")
	check(err)
	fmt.Println(string(out))
	return 0
}
