#!/bin/bash
# ZV-E1 (firmware 2.02), PAL cameras: XAVC S 4K 25p 100M 4:2:0 8-bit records HEVC 4:2:0 10-bit (the contributed design in contrib/zv-e1/hevc25; it ran on one PAL ZV-E1).
# WRITES into the camera's memory (libmpr.so; not firmware, not settings). A cold boot (battery out for 10 seconds) returns it to stock. Put back with hevc25_putback.
# On its own this gives a normal 4K HEVC clip; with an open-gate state use that launcher's --hevc option instead (the read-only check at the start of a session refuses a camera that already holds a state).
# Record in the menu entry XAVC S 4K 25p 100M 4:2:0 8-bit only. Cold boot with the battery out before running, stills mode.
cd "$(dirname "$0")" || exit 1
exec "$PWD/run.sh" apply hevc25 "$@"
