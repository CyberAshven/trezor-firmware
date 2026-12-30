#!/usr/bin/env bash
# run.sh ELF PORT pytest-args...   one emulator per port, so runs can go side by side
# The flash file lives in memory and sync() does nothing (nosync.c): the emulator
# otherwise flushes every disk of the machine after each flash write.
source "${TOOLS:?}/env.sh"
elf=$1 port=$2; shift 2
dir=$(mktemp -d "${TMPDIR:-/tmp}/t1emu.XXXX")
cd "$dir"; LD_PRELOAD=$TOOLS/nosync.so TREZOR_UDP_PORT=$port "$elf" > emu.log 2>&1 & pid=$!
trap 'kill $pid 2>/dev/null; wait $pid 2>/dev/null' EXIT
cd "$REPO"; TREZOR_PATH=udp:127.0.0.1:$port python legacy/script/wait_for_emulator.py || exit 9
TREZOR_PATH=udp:127.0.0.1:$port nice -n 10 python -u -m pytest -p no:cacheprovider -q "$@"
