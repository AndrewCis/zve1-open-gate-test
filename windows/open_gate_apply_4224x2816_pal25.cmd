@echo off
rem ZV-E1 (firmware 2.02) set to PAL: the 4224x2816 state, 4K 25p, standard record settings (the encoder step K19; its 300 Mbps twin R19 is the one that was run). Put back with open_gate_putback_4224x2816_pal25. (Windows launcher: not run here; the macOS one is.)
rem WRITES into the camera's memory (not firmware, not settings). A cold boot (battery out for 10 seconds) returns it to stock.
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  echo Python environment missing: run setup.cmd first.
  pause
  exit /b 1
)
".venv\Scripts\python.exe" -I -B "tools\camera_tests\CT6_memory_read_check\zv_apply.py" apply4224pal25 %*
echo.
pause
