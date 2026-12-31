package main

import (
	"bytes"
	"crypto/sha256"
	"encoding/hex"
	"fmt"

	"github.com/tyler-smith/go-bip39"
	"golang.org/x/crypto/blake2b"

	"github.com/QuantumDAG/QDAG/v2/cmd/qdagwallet/libqdagwallet"
	"github.com/QuantumDAG/QDAG/v2/domain/consensus/utils/mldsa"
	"github.com/QuantumDAG/QDAG/v2/util"
)

// mldsaKeys prints the keys of level of the fixed mnemonic with and without a BIP39 passphrase.
//
// qdagwallet has no passphrases, so the TREZOR keys are derived here the way libqdagwallet derives
// them, and the same code is checked against libqdagwallet for the empty passphrase.
func mldsaKeys(level mldsa.Level) {
	for _, passphrase := range []string{"", "TREZOR"} {
		seed := bip39.NewSeed(mnemonic, passphrase)
		fmt.Printf("==================== BIP39 passphrase %q ====================\n", passphrase)
		fmt.Printf("bip39 seed: %s\n", hex.EncodeToString(seed))
		for _, multisig := range []bool{false, true} {
			domain := fmt.Sprintf("QuantumDAGMLDSA%dKeySeed", level.Number())
			if multisig {
				domain = fmt.Sprintf("QuantumDAGMLDSA%dMultiSigKeySeed", level.Number())
			}
			for _, path := range []string{"m/0/0", "m/0/1", "m/1/0", "m/1/1"} {
				hasher, err := blake2b.New256(seed)
				check(err)
				_, _ = hasher.Write([]byte(domain + "\x00" + path))
				var keySeed [mldsa.SeedSize]byte
				copy(keySeed[:], hasher.Sum(nil))
				publicKey, _, err := mldsa.NewKeyFromSeed(level, &keySeed)
				check(err)
				if passphrase == "" {
					want, _, err := libqdagwallet.MLDSAKeyFromMnemonic(level, mnemonic, path, multisig)
					check(err)
					if !bytes.Equal(want.Bytes(), publicKey.Bytes()) {
						fail("libqdagwallet derives another key for " + domain + " " + path)
					}
				}

				keyHash := util.HashBlake2b(publicKey.Bytes())
				fmt.Printf("\n[%s] %s\n  kseed=%x\n  pk_sha256=%x (len %d)\n  pkhash=%x\n",
					domain, path, keySeed, sha256.Sum256(publicKey.Bytes()), len(publicKey.Bytes()), keyHash)
				if multisig {
					continue
				}
				redeem, err := libqdagwallet.MLDSASingleSigRedeemScript(level, keyHash)
				check(err)
				for _, p := range prefixes[:2] {
					p2pkh, err := libqdagwallet.MLDSAAddress(level, p.params, keyHash)
					check(err)
					p2sh, err := libqdagwallet.MLDSAScriptHashAddress(level, p.params, keyHash)
					check(err)
					fmt.Printf("  %s P2PKH-MLDSA%d: %s\n  %s P2SH(P2PKH-MLDSA%d): %s\n",
						p.name, level.Number(), p2pkh, p.name, level.Number(), p2sh)
				}
				fmt.Printf("  redeem=%x\n", redeem)
			}
		}
		fmt.Println()
	}
}
