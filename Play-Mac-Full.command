#!/bin/zsh
set -eu
here="${0:A:h}"
root="${UE_ROOT:-/Users/Shared/Epic Games/UE_5.8}"
editor="$root/Engine/Binaries/Mac/UnrealEditor.app/Contents/MacOS/UnrealEditor"
if [[ ! -x "$editor" ]]; then
  print -u2 "Unreal Engine 5.8 was not found. Set UE_ROOT to its installation folder."
  exit 1
fi
exec "$editor" "$here/OshawaCourtice.uproject" -game -windowed -ResX=1920 -ResY=1080 -NoSplash -ExecCmds="r.ScreenPercentage 100" "$@"
