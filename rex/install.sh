#!/bin/bash
set -euo pipefail
[ -d /Applications/Rex.app ] && exit 0

feed=https://blob.superlogical.com/public/rex-app/stable-arm64/appcast.xml
url=$(curl -fsSL "$feed" | grep -oE 'https://blob\.superlogical\.com/[^"]+\.dmg' | head -1)
[ -n "$url" ] || {
  echo "rex: no download found in $feed" >&2; exit 1
}

tmp=$(mktemp -d)
trap 'hdiutil detach -quiet "$tmp/mnt" 2>/dev/null || true; rm -rf "$tmp"' EXIT
echo "rex: downloading $url"
curl -fsSL "$url" -o "$tmp/rex.dmg"
hdiutil attach -quiet -nobrowse -readonly -mountpoint "$tmp/mnt" "$tmp/rex.dmg"

# Only install an app signed by Rex's developer.
codesign --verify --deep --strict \
  -R='anchor apple generic and certificate leaf[subject.OU] = "AG92C3PT77"' "$tmp/mnt/Rex.app"
ditto "$tmp/mnt/Rex.app" /Applications/Rex.app
echo "rex: installed"
