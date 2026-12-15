@echo off
setlocal EnableExtensions
if not defined UE_ROOT for /f "tokens=2,*" %%A in ('reg query "HKLM\SOFTWARE\EpicGames\Unreal Engine\5.8" /v InstalledDirectory 2^>nul ^| findstr /i InstalledDirectory') do set "UE_ROOT=%%B"
if not defined UE_ROOT set "UE_ROOT=%ProgramFiles%\Epic Games\UE_5.8"
set "PROJECT=%~dp0OshawaCourtice.uproject"
set "UAT=%UE_ROOT%\Engine\Build\BatchFiles\RunUAT.bat"
set "EDITOR=%UE_ROOT%\Engine\Binaries\Win64\UnrealEditor-Cmd.exe"
set "MAP=/Game/OC/Maps/L_OshawaCourtice"
set "DEST=%~dp0Saved\Win64-Development"
if not exist "%UAT%" goto :missing
if not exist "%EDITOR%" goto :missing
if not exist "%DEST%" mkdir "%DEST%"
if not exist "%DEST%" exit /b 1

echo [1/3] Generating HLODs for the city.
"%EDITOR%" "%PROJECT%" %MAP% -run=WorldPartitionBuilderCommandlet -Builder=WorldPartitionHLODsBuilder -SetupHLODs -BuildHLODs -AllowCommandletRendering -unattended -nop4 -stdout -FullStdOutLogOutput
if errorlevel 1 goto :failed
echo [2/3] Packaging the Win64 Development build.
call "%UAT%" BuildCookRun -project="%PROJECT%" -nop4 -unattended -installed -skipbuildeditor -nocompileeditor -platform=Win64 -clientconfig=Development -cook -map=%MAP% -stage -pak -iostore -archive -archivedirectory="%DEST%" -utf8output
if errorlevel 1 goto :failed
set "GAME=%DEST%\Windows\OshawaCourtice.exe"
if not exist "%GAME%" goto :failed
echo [3/3] Starting a 1500-frame map load test.
set "SMOKE=%DEST%\Smoke-%RANDOM%-%RANDOM%.log"
start "" /wait "%GAME%" -unattended -windowed -ResX=1920 -ResY=1080 -nosound -benchmark -fps=60 -seconds=25 -abslog="%SMOKE%"
if errorlevel 1 goto :failed
if not exist "%SMOKE%" goto :failed
findstr /i /c:"Bringing World /Game/OC/Maps/L_OshawaCourtice" /c:"LoadMap(/Game/OC/Maps/L_OshawaCourtice)" "%SMOKE%" >nul
if errorlevel 1 goto :failed
findstr /i /c:"Fatal error:" /c:"Blueprint Runtime Error" /c:"Failed to load package" /c:"Failed to compile Material" "%SMOKE%" >nul
if not errorlevel 1 goto :failed
echo Startup test passed. A route and frame-time test still require a live run.
echo "%GAME%"
echo "%SMOKE%"
exit /b 0
:missing
echo Install Unreal Engine 5.8 with Windows support or set UE_ROOT to the installation folder.
exit /b 1
:failed
echo Build or launch test failed. Review the Unreal logs and the output above.
echo "%SMOKE%"
exit /b 1
