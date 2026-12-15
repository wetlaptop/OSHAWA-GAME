#!/bin/zsh
set -eu
here="${0:A:h}"
root="${UE_ROOT:-/Users/Shared/Epic Games/UE_5.8}"
cmd="$root/Engine/Binaries/Mac/UnrealEditor-Cmd"
if [[ ! -x "$cmd" ]]; then
  print -u2 "Unreal Engine 5.8 was not found. Set UE_ROOT to its installation folder."
  exit 1
fi
exec "$cmd" "$here/OshawaCourtice.uproject" /Game/OC/Maps/L_OshawaCourtice -run=WorldPartitionBuilderCommandlet -Builder=WorldPartitionHLODsBuilder -SetupHLODs -BuildHLODs -AllowCommandletRendering -unattended -nop4 -stdout -FullStdOutLogOutput
