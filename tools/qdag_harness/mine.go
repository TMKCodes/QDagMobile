package main

import (
	"fmt"
	"strconv"
	"strings"

	"github.com/QuantumDAG/QDAG/v2/app/appmessage"
	"github.com/QuantumDAG/QDAG/v2/infrastructure/network/rpcclient"
)

// mine submits count blocks paying address to a devnet node that skips proof of work, so a test
// chain grows in seconds. No other node accepts these blocks.
func mine(rpcAddress, address, countText string) {
	count, err := strconv.Atoi(countText)
	check(err)
	client, err := rpcclient.NewRPCClient(rpcAddress)
	check(err)
	// The node wants a hash with each block but does not check it when it skips proof of work.
	powHash := strings.Repeat("0", 64)
	for i := 0; i < count; i++ {
		template, err := client.GetBlockTemplate(address, "qdag_harness")
		check(err)
		block, err := appmessage.RPCBlockToDomainBlock(template.Block, powHash)
		check(err)
		_, err = client.SubmitBlockAlsoIfNonDAA(block, powHash)
		check(err)
	}
	fmt.Println("mined", count)
}
