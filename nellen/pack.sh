#!/usr/bin/env bash
# nellen/pack.sh <folder with one addon folder for each platform> <version> <zip>: one addon for all of them, the same bytes for the same files
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
from=$1 version=$2 zip=$(realpath -m "$3")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
out=$work/godot-livekit
mkdir -p "$out/bin"
for one in "$from"/*/; do cp -r "$one"bin/. "$out/bin/"; done
cp "$here/../addons/godot-livekit/godot-livekit.gdextension" "$out/"
[ ! -f "$here/../addons/godot-livekit/godot-livekit.gdextension.uid" ] || cp "$here/../addons/godot-livekit/godot-livekit.gdextension.uid" "$out/"
sed -i 's|"res://addons/godot-livekit/bin/livekit.dll": ""}|"res://addons/godot-livekit/bin/livekit.dll": "", "res://addons/godot-livekit/bin/msvcp140.dll": "", "res://addons/godot-livekit/bin/vcruntime140.dll": "", "res://addons/godot-livekit/bin/vcruntime140_1.dll": ""}|' "$out/godot-livekit.gdextension"
grep -q vcruntime140_1 "$out/godot-livekit.gdextension" || { echo "the runtime files are not named in the description"; exit 1; }
cp -r "$here/licences" "$out/licences"
echo "$version" > "$out/VERSION"
for need in libgodot-livekit.linux.x86_64.so liblivekit_ffi.so liblivekit.so libgodot-livekit.windows.x86_64.dll livekit_ffi.dll livekit.dll msvcp140.dll vcruntime140.dll vcruntime140_1.dll libgodot-livekit.web.wasm32.nothreads.wasm; do
  [ -s "$out/bin/$need" ] || { echo "$need is missing"; exit 1; }
done
find "$out" -type f ! -perm -u+x -exec chmod 644 {} +
find "$out" -exec touch -d 2026-12-30T00:00:00Z {} +
rm -f "$zip"
(cd "$work" && find godot-livekit -type f | LC_ALL=C sort | TZ=UTC zip -q -X "$zip" -@)
sha256sum "$zip"
