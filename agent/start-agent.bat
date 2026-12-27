@echo off
title ScanAurPrint Windows Agent v2.0
cd /d "%~dp0"

echo ===================================================
echo   ScanAurPrint Windows Print Spooler (Auto-Starter)
echo ===================================================
echo.

if not exist "%~dp0bin" mkdir "%~dp0bin"

for /f "usebackq delims=" %%U in (`powershell -NoProfile -Command "(Get-Content 'config.json' -Raw | ConvertFrom-Json).agentExeUrl"`) do set "AGENT_EXE_URL=%%U"
for /f "usebackq delims=" %%U in (`powershell -NoProfile -Command "(Get-Content 'config.json' -Raw | ConvertFrom-Json).sumatraExeUrl"`) do set "SUMATRA_EXE_URL=%%U"

if not exist "%~dp0PrintFlow-Agent.exe" (
    if defined AGENT_EXE_URL (
        echo Downloading PrintFlow-Agent.exe ^(first-time setup^)...
        where curl.exe >nul 2>nul && (
            curl.exe -fL --progress-bar "%AGENT_EXE_URL%" -o "%~dp0PrintFlow-Agent.exe.tmp" && move /y "%~dp0PrintFlow-Agent.exe.tmp" "%~dp0PrintFlow-Agent.exe" >nul
        ) || (
            powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference = 'SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%AGENT_EXE_URL%' -OutFile 'PrintFlow-Agent.exe.tmp' -UseBasicParsing; Move-Item -Force 'PrintFlow-Agent.exe.tmp' 'PrintFlow-Agent.exe'"
        )
    )
)

if not exist "%~dp0bin\SumatraPDF.exe" (
    if defined SUMATRA_EXE_URL (
        echo Downloading SumatraPDF.exe ^(first-time setup^)...
        where curl.exe >nul 2>nul && (
            curl.exe -fL --progress-bar "%SUMATRA_EXE_URL%" -o "%~dp0bin\SumatraPDF.exe.tmp" && move /y "%~dp0bin\SumatraPDF.exe.tmp" "%~dp0bin\SumatraPDF.exe" >nul
        ) || (
            powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference = 'SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%SUMATRA_EXE_URL%' -OutFile 'bin\SumatraPDF.exe.tmp' -UseBasicParsing; Move-Item -Force 'bin\SumatraPDF.exe.tmp' 'bin\SumatraPDF.exe'"
        )
    )
)

if exist "%~dp0PrintFlow-Agent.exe" (
    echo Starting standalone PrintFlow-Agent.exe...
    "%~dp0PrintFlow-Agent.exe"
    pause
    exit /b 0
)

where node >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [INFO] Node.js not found. Attempting automatic LTS install via winget...
    winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
    where node >nul 2>nul
    if %ERRORLEVEL% neq 0 (
        echo [ERROR] Please install Node.js LTS from https://nodejs.org and re-run this file.
        pause
        exit /b 1
    )
)

echo Starting ScanAurPrint Hardware Agent...
node "%~dp0printflow-agent.mjs"
pause
