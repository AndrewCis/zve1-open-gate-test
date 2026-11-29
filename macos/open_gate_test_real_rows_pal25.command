#!/bin/bash
# ZV-E1 (firmware 2.02) set to PAL: the real-rows test: only the new sensor side, into the proven 3840x2560 file (a 3840x2560 25p clip made from 4224x2816 real rows). Tested. Put back with open_gate_test_real_rows_pal25_putback.
# WRITES into the camera's memory (not firmware, not settings). A cold boot (battery out for 10 seconds) returns it to stock.
# Record only at 25p (XAVC S 4K or XAVC HS 4K); SteadyShot Off, Standard, Active and Dynamic Active are covered. APS-C, Proxy and S&Q off. Shoot 4K only.
# Do NOT play the clips on the camera (it hung once): use a computer. The camera must be at 3:2 preview (press C2) and in stills mode for the put back.
cd "$(dirname "$0")" || exit 1
exec "$PWD/run.sh" apply realrowspal25 "$@"
