#!/bin/bash
# One shared entry point for compositor keys and Fn keys.
set -euo pipefail
ROFI_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# A second press closes the menu. Never stack launchers.
if pgrep -u "$(id -u)" -x rofi >/dev/null; then
    pkill -u "$(id -u)" -x rofi || true
    exit 0
fi

case "${1:-apps}" in
    power) exec "$ROFI_DIR/scripts/power.sh" ;;
    keys) exec "$ROFI_DIR/scripts/keybinds.sh" ;;
    phone) exec "$ROFI_DIR/scripts/phone.sh" ;;
    apps) mode=drun ;;
    run) mode=run ;;
    files) mode=filebrowser ;;
    clipboard) mode=clipboard ;;
    *) printf 'Kullanım: %s {apps|run|files|clipboard|power|keys|phone}\n' "$0" >&2; exit 2 ;;
esac

args=(-config "$ROFI_DIR/config.rasi" -show "$mode"
      -modi "drun,run,filebrowser,clipboard:python3 \"$ROFI_DIR/scripts/clipboard.py\"")
# Any local image can be used. A fresh clone has a built-in text fallback.
if [ -f "$ROFI_DIR/images/portrait.jpg" ]; then
    args+=(-theme-str "art { background-image: url(\"$ROFI_DIR/images/portrait.jpg\", height); children: []; }")
elif [ -f "$ROFI_DIR/images/portrait.png" ]; then
    args+=(-theme-str "art { background-image: url(\"$ROFI_DIR/images/portrait.png\", height); children: []; }")
fi
# Use a managed floating window: screenshot tools can take focus without
# fighting a Wayland layer-shell exclusive keyboard grab.
exec rofi -x11 -normal-window -steal-focus "${args[@]}"
