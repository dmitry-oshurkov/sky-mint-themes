#!/bin/sh
set -eu

dest="${1:-/out}"
target="$dest/usr/share/themes"

mkdir -p "$target"
cp -R /usr/share/themes/. "$target/"

echo "Themes are ready in $target"
