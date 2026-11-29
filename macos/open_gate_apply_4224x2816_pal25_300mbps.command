#!/bin/bash
# ZV-E1 (firmware 2.02) set to PAL: the 4224x2816 state, 4K 25p, 100M settings at 300 Mbps (V60 / V90 card). Run on one PAL ZV-E1: clean clips in all four SteadyShot settings. Put back with open_gate_putback_4224x2816_pal25_300mbps.
# WRITES into the camera's memory (not firmware, not settings). A cold boot (battery out for 10 seconds) returns it to stock.
# Record only at 25p (XAVC S 4K or XAVC HS 4K); SteadyShot Off, Standard, Active and Dynamic Active are covered. APS-C, Proxy and S&Q off. Shoot 4K only.
# The camera cannot play 4224x2816 (it says "nicht darstellbar"; once a play attempt hung it): use a computer. The camera must be at 3:2 preview (press C2) and in stills mode for the put back.
cd "$(dirname "$0")" || exit 1
exec "$PWD/run.sh" apply apply4224pal25 --rate300 "$@"
