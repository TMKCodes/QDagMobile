# Run the web version

Browsers cannot open the gRPC connection a node speaks. The program in `bridge` takes the
wallet's messages over a WebSocket and passes them to a node. It also serves the app, so one
address does both:

| Address | What it is |
| --- | --- |
| `/` | The app |
| `/rpc/testnet` | The bridge to a testnet node, and the same for `mainnet`, `devnet` and `simnet` |

The recovery phrase and keys never leave the browser. Transactions are signed there.

## With Docker

The image holds the app and the bridge. It builds both, so you need neither Flutter nor Go. The
first build takes several minutes.

With a testnet node you already have:

```bash
QDAG_NODE=192.168.1.10:44412 docker compose up -d --build
```

In PowerShell, set it first with `$env:QDAG_NODE = "192.168.1.10:44412"`. For a node on the same
computer, use `host.docker.internal:44412`. On Linux, that node must also listen on Docker's
address, not only on `127.0.0.1`: start it with `--rpcallowip` and Docker's network, such as
`172.16.0.0/12`.

With a node of its own, after building the node's image once in its repository with
`docker build -t qdag:latest .`:

```bash
docker compose --profile node up -d --build
```

Then open `http://localhost:8099`. The wallet shows balances once the node has synced. For the
internet, put an HTTPS server in front of it as below.

Without Compose:

```bash
docker build -t quantumdag-web .
docker run -d -p 127.0.0.1:8099:8099 quantumdag-web -node testnet=192.168.1.10:44412
```

## Without Docker

You need a node that runs with `--utxoindex`, best on the same machine. Leave its RPC port off
the internet: only the bridge has to reach it.

```bash
flutter build web --release --no-web-resources-cdn
cd bridge && go build -o quantumdag-bridge .
./quantumdag-bridge -web ../build/web -node testnet=127.0.0.1:44412 -behind-proxy
```

It listens on `127.0.0.1:8099`.

## HTTPS

Put a web server with HTTPS in front of it: browsers do not let
the app keep its keys safely on a page without HTTPS, except on `localhost`. With
[Caddy](https://caddyserver.com) this is the whole configuration, certificate included:

```
wallet.example.com {
	encode
	reverse_proxy 127.0.0.1:8099
}
```

With nginx, turn on WebSockets for `/rpc/` (`proxy_http_version 1.1` and the `Upgrade` and
`Connection` headers), pass on `Host` and set `X-Forwarded-For`.

Use `-behind-proxy` only behind such a server. Without one, visitors could make up their address
and get around the limit for one visitor.

## Options

| Option | |
| --- | --- |
| `-node testnet=host:port` | A node. Repeat it for more networks |
| `-web folder` | The web build. Leave it out to run only the bridge |
| `-listen host:port` | Where to listen, `127.0.0.1:8099` unless set |
| `-origins a.example,b.example` | Other websites that may use this bridge |
| `-max-clients`, `-max-per-address` | Most connections in all (500) and of one visitor (20) |

If the app is on another server than the bridge, build it with
`--dart-define=QDAG_BRIDGE=https://bridge.example.com/` and start the bridge with
`-origins` and the app's address.

## What the bridge lets through

A node's RPC has no login, and can also ban peers, submit blocks and shut the node down. The
bridge passes only the requests the wallet makes, listed in `allowedRequests` in
`bridge/bridge.go`. A new request in the app has to be added there too.

Every request takes one of the node's RPC connections while it lasts, and an open wallet keeps a
few. If the node reports that its limit is exceeded, raise its `--rpcmaxclients`.

## Adding a node in the web version

The app cannot connect to a node's own address there. Enter the address of a bridge instead, such
as `wss://wallet.example.com/rpc/testnet`.
