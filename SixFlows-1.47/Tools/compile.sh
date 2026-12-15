#!/usr/bin/env bash
# Unity 2022.3 managed API compile check. Supply reference directories externally.
set -euo pipefail
if [[ $# != 4 ]]; then
  echo 'Usage: bash Tools/compile.sh NETSTANDARD_REFS UNITY_PLAYER_REFS UNITY_EDITOR_REFS EMPTY_OUTPUT_DIRECTORY'
  exit 2
fi
project="$(cd "$(dirname "$0")/.." && pwd)"
refs="$(realpath "$1")"; player="$(realpath "$2")"; editor="$(realpath "$3")"
mkdir -p "$4"
out="$(realpath "$4")"
if [[ -n "$(ls -A "$out")" ]]; then echo 'Choose an empty directory'; exit 1; fi
dotnet="$(command -v dotnet)"
sdk="$(dotnet --list-sdks | awk '$1~/^8\./ {dir=substr($2,2,length($2)-2)"/"$1} END {print dir}')"
csc="$sdk/Roslyn/bincore/csc.dll"
mapfile -d '' runtime_scripts < <(find "$project/Assets" -type f -name '*.cs' ! -path '*/Editor/*' -print0|sort -z)
mapfile -d '' editor_scripts < <(find "$project/Assets" -type f -name '*.cs' -path '*/Editor/*' -print0|sort -z)
common=(-noconfig -nologo -nostdlib+ -langversion:9.0 -target:library -deterministic -nullable:disable -unsafe- -warnaserror)
defs="UNITY_2022_3_62,UNITY_2022_3,UNITY_2022,UNITY_2022_3_OR_NEWER,UNITY_2021_3_OR_NEWER,UNITY_2020_3_OR_NEWER,UNITY_5_3_OR_NEWER,UNITY_STANDALONE_WIN,UNITY_STANDALONE,ENABLE_MONO,NET_STANDARD,NET_STANDARD_2_0,NET_STANDARD_2_1"
editor_defs="$defs,UNITY_EDITOR,UNITY_EDITOR_WIN,UNITY_ASSERTIONS"
netrefs=("$refs"/*.dll);editorrefs=("$editor"/*.dll);playerrefs=("$player"/*.dll)
echo "Unity 2022.3.62f2 API references, C# 9, .NET Standard 2.1. Runtime scripts ${#runtime_scripts[@]}, editor scripts ${#editor_scripts[@]}."
"$dotnet" "$csc" "${common[@]}" -define:"$defs" "${netrefs[@]/#/-r:}" "${playerrefs[@]/#/-r:}" -out:"$out/Standalone.dll" "${runtime_scripts[@]}"
"$dotnet" "$csc" "${common[@]}" -define:"$editor_defs" "${netrefs[@]/#/-r:}" "${editorrefs[@]/#/-r:}" -out:"$out/Assembly-CSharp.dll" "${runtime_scripts[@]}"
"$dotnet" "$csc" "${common[@]}" -define:"$editor_defs" "${netrefs[@]/#/-r:}" "${editorrefs[@]/#/-r:}" -r:"$out/Assembly-CSharp.dll" -out:"$out/Assembly-CSharp-Editor.dll" "${editor_scripts[@]}"
echo 'Three compilation checks passed. Unity Editor and Unity Player were not launched.'
for built in Standalone Assembly-CSharp;do
  "$dotnet" "$project/Checks/bin/Release/net8.0/Run.dll" --compiled "$out/$built.dll" >"$out/$built.txt"
  cmp "$project/Checks/results.txt" "$out/$built.txt"
  echo "$built.dll managed study run under .NET 8 matched the baseline."
done
