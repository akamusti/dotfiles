#!/bin/bash
set -euo pipefail
ROFI_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
# DMS remains the existing keybind provider, but the UI is Rofi.
if ! data=$(dms keybinds show hyprland); then
    notify-send 'Kısayollar' 'Hyprland kısayolları okunamadı.'
    exit 1
fi
printf '%s' "$data" | python3 -c '
import json, sys
obj=json.load(sys.stdin)
for category, binds in obj.get("binds", {}).items():
    for item in binds:
        key=item.get("key", "")
        description=item.get("desc") or item.get("action", "")
        print(f"{key:28} {description}".replace("\x00", " ").replace("\n", " "))
' | rofi -x11 -normal-window -steal-focus -config "$ROFI_DIR/config.rasi" -theme "$ROFI_DIR/themes/menu.rasi" -dmenu -i \
    -p 'Kısayollar' -theme-str 'window { width: 1000px; height: 620px; } listview { lines: 12; } entry { placeholder: "Tuş veya işlem ara…"; }' >/dev/null || true
