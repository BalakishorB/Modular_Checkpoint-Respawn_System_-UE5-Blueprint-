@echo off
:: Auto-launch correct UE version for a .uproject file

:: Get full path of the project
set "project=%~1"

if "%project%"=="" (
    echo Please drag and drop a .uproject file onto this script.
    pause
    exit /b
)

:: Detect engine version from the .uproject file
for /f "usebackq tokens=*" %%a in ('type "%project%"') do (
    echo %%a | findstr /c:"\"EngineAssociation\"" >nul
    if not errorlevel 1 (
        set "engine=%%a"
    )
)

:: Default paths for your UE versions
set "UE54=D:\UnrealEngine\UE_5.4\Engine\Binaries\Win64\UnrealEditor.exe"
set "UE57=D:\UnrealEngine\UE_5.7\Engine\Binaries\Win64\UnrealEditor.exe"

:: Decide which UE to launch
echo %engine% | findstr "5.4" >nul
if not errorlevel 1 (
    "%UE54%" "%project%"
    exit /b
)

echo %engine% | findstr "5.7" >nul
if not errorlevel 1 (
    "%UE57%" "%project%"
    exit /b
)

:: If version not detected, ask user to choose
echo Could not detect engine version. Launching UE 5.7 by default.
"%UE57%" "%project%"