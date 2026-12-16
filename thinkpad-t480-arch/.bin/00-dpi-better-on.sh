#!/usr/bin/env bash
## 00-dpi-better-on
## Bigger, easier-to-read text on the T480 (14" 1920x1080 panel, ~158 physical DPI).
## Sets X DPI to 144 (1.5x scale). Revert with 00-dpi-normal-on.sh

set -euo pipefail

DPI=144
CURSOR=36
XRES="$HOME/.Xresources"

## persist in ~/.Xresources (replace any existing values)
touch "$XRES"
sed -i '/^Xft\.dpi:/d; /^Xcursor\.size:/d' "$XRES"
printf 'Xft.dpi: %s\nXcursor.size: %s\n' "$DPI" "$CURSOR" >> "$XRES"

## apply to the running X session
xrdb -merge "$XRES"
xrandr --dpi "$DPI"

## reload i3 so window titles / bar pick up the new DPI
command -v i3-msg >/dev/null && i3-msg restart >/dev/null 2>&1 || true

echo "DPI set to $DPI. Restart open apps (browser, terminal, etc.) to see the change."
