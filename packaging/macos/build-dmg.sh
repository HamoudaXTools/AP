#!/usr/bin/env bash
# Builds HX IOS TOOL.app and wraps it in a .dmg.
# Usage: build-dmg.sh <path to hx-ios-tool binary> <version> <output.dmg>
set -euo pipefail

bin="$1"
version="$2"
out="$3"
root="$(cd "$(dirname "$0")/../.." && pwd)"
work="$(mktemp -d)"

app="$work/dmg/HX IOS TOOL.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp "$bin" "$app/Contents/MacOS/hx-ios-tool"
sed "s/@VERSION@/$version/g" "$root/packaging/macos/Info.plist" > "$app/Contents/Info.plist"

iconset="$work/hx-ios-tool.iconset"
mkdir -p "$iconset"
for size in 16 32 128 256 512; do
  sips -z $size $size "$root/assets/logo-512.png" --out "$iconset/icon_${size}x${size}.png" >/dev/null
  double=$((size * 2))
  [ $double -le 512 ] && sips -z $double $double "$root/assets/logo-512.png" --out "$iconset/icon_${size}x${size}@2x.png" >/dev/null
done
cp "$root/assets/logo-512.png" "$iconset/icon_256x256@2x.png"
iconutil -c icns "$iconset" -o "$app/Contents/Resources/hx-ios-tool.icns"

ln -s /Applications "$work/dmg/Applications"
hdiutil create -volname "HX IOS TOOL" -srcfolder "$work/dmg" -ov -format UDZO "$out"
