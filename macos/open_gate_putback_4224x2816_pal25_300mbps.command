#!/bin/bash
# ZV-E1 (firmware 2.02) set to PAL: put the 4224x2816 state applied at 300 Mbps back to stock (press C2 until the screen is at 3:2 first, camera in stills mode).
# WRITES into the camera's memory (not firmware, not settings). A cold boot (battery out for 10 seconds) returns it to stock.
# Record only at 25p (XAVC S 4K or XAVC HS 4K); SteadyShot Off, Standard, Active and Dynamic Active are covered. APS-C, Proxy and S&Q off. Shoot 4K only.
# Do NOT play the clips on the camera (it hung once): use a computer. The camera must be at 3:2 preview (press C2) and in stills mode for the put back.
cd "$(dirname "$0")" || exit 1
exec "$PWD/run.sh" apply putback4224pal25 --rate300 "$@"
