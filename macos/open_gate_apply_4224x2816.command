#!/bin/bash
# ZV-E1 (firmware 2.02): apply the 4224x2816 state (NOT RUN ON AN NTSC CAMERA YET; the PAL version ran: see the _pal25 launchers. Its planes step is the fix for the black picture): the central 4224x2816 of the sensor pixel for pixel, the screen at 3:2 and the C2 preview cycle.
# WRITES into the camera's memory (not firmware, not settings). A cold boot (battery out for 10 seconds) returns it to stock.
cd "$(dirname "$0")" || exit 1
exec "$PWD/run.sh" apply apply4224 "$@"
