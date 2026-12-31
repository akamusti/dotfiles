#!/bin/bash
set -euo pipefail
ROFI_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
# Read active bindings so Lua-generated workspace shortcuts are included.
if ! data=$(hyprctl -j binds); then
    notify-send 'Kısayollar' 'Hyprland kısayolları okunamadı.'
    exit 1
fi
printf '%s' "$data" | python3 -c '
import json, sys
obj=json.load(sys.stdin)
modifiers = [(64, "SUPER"), (4, "CTRL"), (8, "ALT"), (1, "SHIFT"),
             (2, "CAPS"), (16, "MOD2"), (32, "MOD3"), (128, "MOD5")]
for item in obj:
    mods = [name for mask, name in modifiers if item.get("modmask", 0) & mask]
    key = item.get("key") or "code:" + str(item.get("keycode", 0))
    key = "+".join(mods + [key])
    if item.get("release"):
        key += " (bırakınca)"
    if item.get("submap"):
        key = item["submap"] + ": " + key
    description = item.get("description") or " ".join(
        str(item.get(field, "")) for field in ("dispatcher", "arg")
    ).strip()
    print(f"{key:28} {description}".replace("\x00", " ").replace("\n", " "))
' | rofi -x11 -normal-window -steal-focus -config "$ROFI_DIR/config.rasi" -theme "$ROFI_DIR/themes/menu.rasi" -dmenu -i \
    -p 'Kısayollar' -theme-str 'window { width: 1000px; height: 620px; } listview { lines: 12; } entry { placeholder: "Tuş veya işlem ara…"; }' >/dev/null || true
