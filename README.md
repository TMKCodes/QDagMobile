# QuantumDAG Mobile

A self-custodial mobile wallet for [QuantumDAG](https://github.com/TMKCodes/QuantumDAG), for Android and iOS, and for Windows, macOS and Linux. It is written in [Dart](https://dart.dev) with [Flutter](https://flutter.dev) and derives from Hoosat Mobile and Kaspium.

- Quantum-safe by default: wallets receive to ML-DSA-87 addresses. ML-DSA-65, ML-DSA-44 and Schnorr addresses are used only when you pick them.
- Create or import a 12 or 24 word recovery phrase. The same phrase opens the same wallet in `qdagwallet`.
- Multisig wallets, view-only wallets, coin selection, fee bumping, contacts, notes and transaction reports.
- Needs only a QuantumDAG node: balances, coins and history all come from its RPC.

## Connecting to a node

The wallet talks to a QuantumDAG node over gRPC. A node's RPC is not open to the internet by default, so most users connect to their own:

```bash
qdag --testnet --utxoindex --rpclisten=0.0.0.0:44412 --saferpc
```

Then choose **Node → Add Node** on the wallet's first screen, or later under **Settings → Network**, and enter the computer's address, such as `192.168.1.10:44412`.

- `--utxoindex` is required. Without it the node cannot look up balances.
- `--saferpc` disables the commands that change the node. The RPC has no password, so only open the port to networks you trust.
- RPC ports: 44410 mainnet, 44412 testnet, 44414 simnet, 44416 devnet.

A node keeps recent blocks only, so transactions older than its pruning point are missing from a wallet that did not read them in time. On testnet the app reads the history from `explorer.hoosat.fi` by default. To use another explorer, set the address of a `qdagexplorer` website under **Settings → Network → Block Explorer**.

## Building

Install the [Flutter SDK](https://docs.flutter.dev/get-started/install), then:

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter build apk      # Android
flutter build ios      # iOS, on macOS only
flutter build windows  # on Windows only
flutter build macos    # on macOS only
flutter build linux    # on Linux only
flutter build web --no-web-resources-cdn
```

- **Windows** needs Visual Studio with **Desktop development with C++** and the component **C++ ATL**, and Developer Mode turned on in the system settings.
- **Linux** needs `clang cmake ninja-build pkg-config libgtk-3-dev libsecret-1-dev`.

GitHub builds all of them for a release. See [docs/RELEASING.md](./docs/RELEASING.md).

### On computers

Scanning QR codes with a camera works only on phones. Paste addresses instead. Linux cannot share files, so exporting contacts and transaction reports does not work there.

### Web

Browsers cannot use the node's gRPC connection, so the web version goes through a small bridge, which also serves the app. It needs Go:

```bash
flutter build web --no-web-resources-cdn
go run -C bridge . -web ../build/web -node testnet=127.0.0.1:44412
```

Then open `http://localhost:8099`. It also runs in Docker. For that, and to put it on the internet, see [docs/WEB.md](./docs/WEB.md).

`flutter run` starts the app on a connected device or emulator.

## Testing

```bash
flutter test
```

The tests check addresses, scripts, signature hashes, masses and signatures against QuantumDAG's own code. With Go installed and the node's source next to this repository as `../QuantumDAG`, they also run transactions signed by the app through its script engine. See [tools/qdag_harness](./tools/qdag_harness/README.md).

`tool/js_check/run.sh` checks the same keys, addresses and signatures as JavaScript, for the web version. It needs Node. `go test ./...` in `bridge` tests the web bridge.

`tool/regenerate_protos.sh` rebuilds the gRPC client from `proto/`, which is copied from the node's `infrastructure/network/netadapter/server/grpcserver/protowire`. `tool/icons/make_icons.sh` rebuilds the icons.

## Translations

See [Translations and translators](./TRANSLATORS.md).

## License

MIT, see [LICENSE](./LICENSE).
