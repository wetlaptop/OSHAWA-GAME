@echo off
setlocal
if not defined UE_ROOT for /f "tokens=2,*" %%A in ('reg query "HKLM\SOFTWARE\EpicGames\Unreal Engine\5.8" /v InstalledDirectory 2^>nul ^| findstr /i InstalledDirectory') do set "UE_ROOT=%%B"
if not defined UE_ROOT set "UE_ROOT=%ProgramFiles%\Epic Games\UE_5.8"
set "EDITOR=%UE_ROOT%\Engine\Binaries\Win64\UnrealEditor.exe"
if not exist "%EDITOR%" (
  echo Unreal Engine 5.8 was not found. Set UE_ROOT to its installation folder.
  exit /b 1
)
start "" "%EDITOR%" "%~dp0OshawaCourtice.uproject" -game -windowed -ResX=1920 -ResY=1080 -NoSplash
