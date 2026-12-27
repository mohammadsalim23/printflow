@echo off
title Remove ScanAurPrint Auto-Start
set SHORTCUT_PATH=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\ScanAurPrint-Agent.lnk

if exist "%SHORTCUT_PATH%" (
    del "%SHORTCUT_PATH%"
    echo [SUCCESS] ScanAurPrint Agent removed from Windows Auto-Start.
) else (
    echo ScanAurPrint was not in Auto-Start.
)

pause
