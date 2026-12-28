#!/bin/bash
# Destructive session actions always require an explicit second selection.
set -euo pipefail
ROFI_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
menu=(rofi -x11 -normal-window -steal-focus -config "$ROFI_DIR/config.rasi" -theme "$ROFI_DIR/themes/menu.rasi" -dmenu -i -no-custom)
if ! selection=$(printf '%s\n' 'Kilitle' 'Uyku' 'Hazırda beklet' 'Oturumu kapat' 'Yeniden başlat' 'Bilgisayarı kapat' |
    "${menu[@]}" -p 'Güç' -theme-str 'entry { placeholder: "Bir işlem seç…"; }'); then
    exit 0
fi
if [ "$selection" != Kilitle ]; then
    if ! answer=$(printf '%s\n' 'Vazgeç' 'Evet, devam et' |
        "${menu[@]}" -p 'Onay' -mesg "$selection?" -selected-row 0 \
        -theme-str 'window { height: 280px; } listview { lines: 2; } entry { placeholder: "İşlemi onayla…"; }'); then
        exit 0
    fi
    [ "$answer" = 'Evet, devam et' ] || exit 0
fi
case "$selection" in
    Kilitle) exec hyprlock ;;
    Uyku|'Hazırda beklet')
        # hypridle also locks in before_sleep_cmd.
        loginctl lock-session "${XDG_SESSION_ID:?Oturum kimliği bulunamadı}"
        if [ "$selection" = Uyku ]; then exec systemctl suspend; else exec systemctl hibernate; fi
        ;;
    'Oturumu kapat') exec hyprctl eval 'hl.dispatch(hl.dsp.exit())' ;;
    'Yeniden başlat') exec systemctl reboot ;;
    'Bilgisayarı kapat') exec systemctl poweroff ;;
esac
