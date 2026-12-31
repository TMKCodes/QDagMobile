module github.com/QuantumDAG/quantumdag_mobile/tools/qdag_harness

go 1.27.5

require (
	github.com/QuantumDAG/QDAG/v2 v2.0.0
	github.com/cloudflare/circl v1.6.5
	github.com/tyler-smith/go-bip39 v1.1.0
	golang.org/x/crypto v0.62.0
)

require (
	github.com/btcsuite/btcutil v1.0.2 // indirect
	github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc // indirect
	github.com/gofrs/flock v0.13.2 // indirect
	github.com/jrick/logrotate v1.1.2 // indirect
	github.com/klauspost/cpuid/v2 v2.4.2 // indirect
	github.com/pkg/errors v0.9.1 // indirect
	github.com/planetscale/vtprotobuf v0.6.1-0.20240319094008-0393e58bdf10 // indirect
	golang.org/x/net v0.65.0 // indirect
	golang.org/x/sys v0.51.0 // indirect
	golang.org/x/term v0.49.0 // indirect
	golang.org/x/text v0.45.0 // indirect
	google.golang.org/genproto/googleapis/rpc v0.0.0-20261214173527-5f09e1c32006 // indirect
	google.golang.org/grpc v1.86.0 // indirect
	google.golang.org/protobuf v1.36.12 // indirect
	lukechampine.com/blake3 v1.5.3 // indirect
)

// The harness checks the app against the reference node itself, so it builds QDAG from a sibling
// checkout rather than a published version.
replace github.com/QuantumDAG/QDAG/v2 => ../../../QuantumDAG
