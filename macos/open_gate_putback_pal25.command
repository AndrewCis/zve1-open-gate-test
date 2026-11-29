#!/bin/bash
# ZV-E1 (firmware 2.02) set to PAL: put the PAL default state (open_gate_apply_pal25) back to stock, the file header height included (press C2 until the screen is at 3:2 first; stills mode).
# WRITES into the camera's memory (not firmware, not settings). A cold boot (battery out for 10 seconds) returns it to stock.
cd "$(dirname "$0")" || exit 1
exec "$PWD/run.sh" apply putbackpal25 "$@"
