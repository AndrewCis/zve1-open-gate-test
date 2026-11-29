@echo off
rem ZV-E1 (firmware 2.02) set to PAL: the 4224x2816 state, 4K 25p, 100M settings at 300 Mbps (V60 / V90 card). Run on one PAL ZV-E1: clean clips in all four SteadyShot settings. Put back with open_gate_putback_4224x2816_pal25_300mbps. (Windows launcher: not run here; the macOS one is.)
rem WRITES into the camera's memory (not firmware, not settings). A cold boot (battery out for 10 seconds) returns it to stock.
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  echo Python environment missing: run setup.cmd first.
  pause
  exit /b 1
)
".venv\Scripts\python.exe" -I -B "tools\camera_tests\CT6_memory_read_check\zv_apply.py" apply4224pal25 --rate300 %*
echo.
pause
