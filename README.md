# Test tools for the BCH P2SH32 and token-aware address work

Kept so the results in the two draft pull requests can be repeated. Not meant to be merged.

**trezor-one** builds and tests the Trezor One emulator (branch `feat/legacy-bch-p2sh32-cashaddr`).

1. Fill `vendor/nanopb`, `vendor/QR-Code-generator`, `vendor/secp256k1-zkp` and `vendor/libopencm3` at the commits the checkout pins.
2. Set `TOOLS`, `REPO` and `VENV`, unpack the Debian packages named in `env.sh`, then `gcc -shared -fPIC -O2 -o nosync.so nosync.c`.
3. `source env.sh`, then run make in `legacy/emulator`, `legacy`, `legacy/firmware/protob` and `legacy/firmware`. For the Bitcoin-only build use a separate copy and set `BITCOIN_ONLY=1`.
4. `run.sh "$REPO/legacy/firmware/trezor.elf" 21324 --ui=test tests/device_tests/bitcoin` gave 415 passed, 169 skipped, 7 expected failures in 86 seconds.

**suite** runs the Suite address tests on the few files they need, without the whole repository (branch `feat/bch-p2sh32-cashaddr` in the trezor-suite fork).

1. Put the files of `packages/utxo-lib`, `packages/utils` and `networks/bitcoin/network-bitcoin-suite-common/src/addressValidator` below `suite/suite/`, with the same paths as in the repository.
2. `npm ci --ignore-scripts`, then run Vitest and `tsc -p tsconfig.suite.json` from another installation that has them and `@types/node`. It gave 1135 passed.
