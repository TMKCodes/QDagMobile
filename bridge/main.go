// Command bridge runs the web version of the wallet.
//
// Browsers cannot open the gRPC stream a QuantumDAG node speaks. The bridge takes the same messages
// over a WebSocket and passes them on, and can serve the web build from the same address:
//
//	bridge -web build/web -node testnet=127.0.0.1:44412
package main

import (
	"context"
	"errors"
	"flag"
	"fmt"
	"log"
	"net"
	"net/http"
	"os"
	"os/signal"
	"strings"
	"syscall"
	"time"
)

type nodeFlags map[string]string

func (n nodeFlags) String() string { return "" }

func (n nodeFlags) Set(value string) error {
	network, address, ok := strings.Cut(value, "=")
	if !ok {
		return errors.New("expected network=host:port, such as testnet=127.0.0.1:44412")
	}
	switch network {
	case "mainnet", "testnet", "devnet", "simnet":
	default:
		return fmt.Errorf("unknown network %q", network)
	}
	if _, _, err := net.SplitHostPort(address); err != nil {
		return err
	}
	if _, ok := n[network]; ok {
		return fmt.Errorf("%s is given twice", network)
	}
	n[network] = address
	return nil
}

func main() {
	nodes := nodeFlags{}
	flag.Var(nodes, "node", "a node's RPC address, as network=host:port. Repeat it for more networks")
	listen := flag.String("listen", "127.0.0.1:8099", "address to serve on")
	web := flag.String("web", "", "folder of the web build to serve too")
	origins := flag.String("origins", "", "other websites that may connect, separated by commas, such as wallet.example.com")
	proxied := flag.Bool("behind-proxy", false, "take the visitor's address from the last X-Forwarded-For entry. Only behind a proxy that sets it")
	maxClients := flag.Int("max-clients", 500, "most open connections")
	maxPerAddress := flag.Int("max-per-address", 20, "most open connections of one visitor")
	flag.Parse()

	if len(nodes) == 0 || flag.NArg() > 0 {
		flag.Usage()
		os.Exit(2)
	}

	mux := http.NewServeMux()
	limits := newLimiter(*maxClients, *maxPerAddress)
	var allowed []string
	if *origins != "" {
		allowed = strings.Split(*origins, ",")
	}
	for network, address := range nodes {
		b, err := newBridge(address, limits)
		if err != nil {
			log.Fatal(err)
		}
		b.origins = allowed
		b.behindProxy = *proxied
		mux.Handle("/rpc/"+network, b)
		log.Printf("/rpc/%s goes to the node at %s", network, address)
	}
	if *web != "" {
		if _, err := os.Stat(*web + "/index.html"); err != nil {
			log.Fatalf("no web build in %s: %v", *web, err)
		}
		mux.Handle("/", newSite(*web))
	}

	server := &http.Server{Addr: *listen, Handler: mux, ReadHeaderTimeout: 10 * time.Second}
	stop, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()
	go func() {
		<-stop.Done()
		// WebSockets are not waited for: wallets connect again by themselves.
		ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
		defer cancel()
		server.Shutdown(ctx)
	}()
	listener, err := net.Listen("tcp", *listen)
	if err != nil {
		log.Fatal(err)
	}
	log.Printf("Serving on http://%s", listener.Addr())
	if err := server.Serve(listener); !errors.Is(err, http.ErrServerClosed) {
		log.Fatal(err)
	}
}
