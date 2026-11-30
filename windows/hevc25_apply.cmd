@echo off
rem ZV-E1 (firmware 2.02), PAL cameras: XAVC S 4K 25p 100M 4:2:0 8-bit records HEVC 4:2:0 10-bit (the contributed design in contrib/zv-e1/hevc25; it ran on one PAL ZV-E1).
rem WRITES into the camera's memory (libmpr.so; not firmware, not settings). A cold boot (battery out for 10 seconds) returns it to stock. Put back with hevc25_putback.
rem On its own this gives a normal 4K HEVC clip; with an open-gate state use that launcher's --hevc option instead (the read-only check at the start of a session refuses a camera that already holds a state).
rem Record in the menu entry XAVC S 4K 25p 100M 4:2:0 8-bit only. Cold boot with the battery out before running, stills mode.
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  echo Python environment missing: run setup.cmd first.
  pause
  exit /b 1
)
".venv\Scripts\python.exe" -I -B "tools\camera_tests\CT6_memory_read_check\zv_apply.py" hevc25 %*
echo.
pause
