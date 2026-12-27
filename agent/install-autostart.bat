@echo off
title Install ScanAurPrint Auto-Start on Windows Boot
cd /d "%~dp0"

echo =======================================================
echo   ScanAurPrint - Auto-Start Setup for Cyber Cafe PC
echo =======================================================
echo.

if not exist "%~dp0bin" mkdir "%~dp0bin"

for /f "usebackq delims=" %%U in (`powershell -NoProfile -Command "(Get-Content 'config.json' -Raw | ConvertFrom-Json).agentExeUrl"`) do set "AGENT_EXE_URL=%%U"
for /f "usebackq delims=" %%U in (`powershell -NoProfile -Command "(Get-Content 'config.json' -Raw | ConvertFrom-Json).sumatraExeUrl"`) do set "SUMATRA_EXE_URL=%%U"

if not exist "%~dp0PrintFlow-Agent.exe" (
    if defined AGENT_EXE_URL (
        echo [1/3] Downloading PrintFlow-Agent.exe ^(one-time setup^)...
        where curl.exe >nul 2>nul && (
            curl.exe -fL --progress-bar "%AGENT_EXE_URL%" -o "%~dp0PrintFlow-Agent.exe.tmp" && move /y "%~dp0PrintFlow-Agent.exe.tmp" "%~dp0PrintFlow-Agent.exe" >nul
        ) || (
            powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference = 'SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%AGENT_EXE_URL%' -OutFile 'PrintFlow-Agent.exe.tmp' -UseBasicParsing; Move-Item -Force 'PrintFlow-Agent.exe.tmp' 'PrintFlow-Agent.exe'"
        )
    )
)

if not exist "%~dp0bin\SumatraPDF.exe" (
    if defined SUMATRA_EXE_URL (
        echo [2/3] Downloading SumatraPDF.exe ^(one-time setup^)...
        where curl.exe >nul 2>nul && (
            curl.exe -fL --progress-bar "%SUMATRA_EXE_URL%" -o "%~dp0bin\SumatraPDF.exe.tmp" && move /y "%~dp0bin\SumatraPDF.exe.tmp" "%~dp0bin\SumatraPDF.exe" >nul
        ) || (
            powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference = 'SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%SUMATRA_EXE_URL%' -OutFile 'bin\SumatraPDF.exe.tmp' -UseBasicParsing; Move-Item -Force 'bin\SumatraPDF.exe.tmp' 'bin\SumatraPDF.exe'"
        )
    )
)

echo [3/3] Setting up silent background launch every time Windows starts...

set SCRIPT_DIR=%~dp0
set VBS_TARGET=%SCRIPT_DIR%run-silent.vbs
set SHORTCUT_PATH=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\PrintFlow-Agent.lnk

powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%SHORTCUT_PATH%'); $s.TargetPath = 'wscript.exe'; $s.Arguments = '\"%VBS_TARGET%\"'; $s.WorkingDirectory = '%SCRIPT_DIR%'; $s.Save()"

if %ERRORLEVEL% equ 0 (
    taskkill /F /IM PrintFlow-Agent.exe >nul 2>nul
    wscript.exe "%VBS_TARGET%"
    echo.
    echo [SUCCESS] ScanAurPrint Agent is now running in the background and will auto-start on boot!
    echo Zero manual clicks needed by shopkeeper in the morning.
) else (
    echo [ERROR] Failed to create startup shortcut.
)

echo.
pause
