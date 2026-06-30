@echo off
REM ============================================================
REM  Moritzsoft Mediacenter  -  Build-Script
REM  Erzeugt eine einzelne Mediacenter.exe (onefile, kein Konsolenfenster)
REM  Auf einem WINDOWS-Rechner ausfuehren (PyInstaller cross-compiled nicht).
REM ============================================================
setlocal
cd /d "%~dp0"

echo [1/3] Abhaengigkeiten installieren...
python -m pip install --upgrade pip
python -m pip install pyinstaller pystray pillow
if errorlevel 1 (
  echo.
  echo FEHLER: pip-Installation fehlgeschlagen. Ist Python im PATH?
  pause
  exit /b 1
)

echo.
echo [2/3] Exe bauen...
pyinstaller --onefile --noconsole --name Mediacenter --icon icon.ico ^
  --hidden-import pystray._win32 server.py
if errorlevel 1 (
  echo.
  echo FEHLER beim Bauen.
  pause
  exit /b 1
)

echo.
echo [3/3] Fertig.
echo Die Exe liegt in:  %cd%\dist\Mediacenter.exe
echo.
echo Doppelklick auf Mediacenter.exe:
echo   - startet den Server auf Port 5001
echo   - traegt sich in den Autostart ein
echo   - oeffnet das Mediacenter im Vollbild (Chrome/Edge Kiosk)
echo.
pause
endlocal
