#!/bin/bash
# KDE Connect: select a reachable paired device; never share clipboard automatically.
set -euo pipefail
ROFI_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
menu=(rofi -x11 -normal-window -steal-focus -config "$ROFI_DIR/config.rasi"
      -theme "$ROFI_DIR/themes/menu.rasi" -dmenu -i -no-custom -format i)
note() { notify-send -a 'KDE Connect' 'Telefon' "$1"; }
choose() { printf '%s\n' "${@:2}" | "${menu[@]}" -p "$1"; }
settings() { kdeconnect-app >/dev/null 2>&1 & }
send() {
    if kdeconnect-cli --device "$device" "$@"; then
        note 'Telefona gönderildi.'
    else
        note 'Gönderilemedi. Telefonda KDE Connect açık ve cihaz bağlı olmalı.'
        return 1
    fi
}
command -v kdeconnect-cli >/dev/null || { note 'kde-connect paketi kurulu değil.'; exit 1; }

if ! devices=$(kdeconnect-cli --list-available --id-name-only); then
    note 'KDE Connect servisine ulaşılamadı.'
    exit 1
fi
ids=(); names=()
while IFS=' ' read -r id name; do
    [ -n "$id" ] || continue
    ids+=("$id"); names+=("${name:-$id}")
done <<< "$devices"

if [ "${#ids[@]}" -eq 0 ]; then
    if ! choice=$(choose 'Telefon bağlı değil' 'Cihazları yenile' 'Eşleştirme / ayarlar'); then exit 0; fi
    case "$choice" in
        0) kdeconnect-cli --refresh; note 'Arama başlatıldı. iPhone’da uygulamayı açık tutup menüyü tekrar aç.' ;;
        1) settings ;;
    esac
    exit 0
fi

index=0
if [ "${#ids[@]}" -gt 1 ]; then
    if ! index=$(choose 'Telefon seç' "${names[@]}"); then exit 0; fi
fi
[[ "$index" =~ ^[0-9]+$ ]] && [ "$index" -lt "${#ids[@]}" ] || exit 0
device="${ids[$index]}"
if ! choice=$(choose "${names[$index]}" 'Dosya gönder' 'Panodaki metni / linki gönder' 'Telefonu çaldır' 'Cihazları yenile' 'KDE Connect ayarları'); then exit 0; fi
case "$choice" in
    0)
        command -v kdialog >/dev/null || { note 'Dosya seçmek için kdialog gerekli.'; exit 1; }
        if ! file=$(kdialog --title 'Telefona dosya gönder' --getopenfilename "${HOME}/"); then exit 0; fi
        [ -f "$file" ] && [ -r "$file" ] || { note 'Okunabilir bir dosya seçilmedi.'; exit 1; }
        send --share "$file"
        ;;
    1)
        if ! text=$(wl-paste --no-newline --type text); then
            note 'Panoda metin veya link yok.'; exit 1
        fi
        [ -n "$text" ] || { note 'Pano boş.'; exit 0; }
        # Wayland clipboard access is explicit; URLs open via the share plugin.
        if [[ "$text" =~ ^https?://[^[:space:]]+$ ]]; then
            send --share "$text"
        else
            send --share-text "$text"
        fi
        ;;
    2)
        if kdeconnect-cli --device "$device" --ring; then
            note 'Çaldırma isteği gönderildi.'
        else
            note 'Telefon çaldırılamadı. Uygulamanın açık ve özelliğin etkin olduğunu kontrol et.'; exit 1
        fi
        ;;
    3) kdeconnect-cli --refresh; note 'Cihaz araması başlatıldı.' ;;
    4) settings ;;
esac
