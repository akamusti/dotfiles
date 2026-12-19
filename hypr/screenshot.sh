#!/bin/bash
# screenshot.sh — ekran goruntusu araci: flameshot (hyprshot/swappy yerine).
# hyprland.conf/.lua Print bindleri buraya gelir. flameshot'in kendi
# editoru var (cizim/metin/numaralandirma); ayari ~/.config/flameshot/.
mkdir -p ~/Pictures

case "$1" in
  # Print: bolge sec, flameshot editoru ile duzenle/kaydet/kopyala
  region) flameshot gui ;;
  # SHIFT+Print: bolge sec, editor acmadan panoya
  region-clip) flameshot gui --clipboard --accept-on-select ;;
  # SUPER+Print: aktif pencereyi panoya
  window)
    GEO=$(hyprctl activewindow -j 2>/dev/null | jq -r '"\(.size[0])x\(.size[1])+\(.at[0])+\(.at[1])"' 2>/dev/null)
    if [ -n "$GEO" ] && [ "$GEO" != "nullxnull+null+null" ]; then
      flameshot gui --region "$GEO" --clipboard --accept-on-select
    else
      flameshot gui --clipboard --accept-on-select
    fi ;;
  # SUPER+SHIFT+Print: tam ekran dosyaya
  full)
    F=~/Pictures/screenshot-$(date +%F-%H%M%S).png
    flameshot full --path "$F" && notify-send -a OSD -r 9997 -t 1500 "Ekran görüntüsü kaydedildi" ;;
  *) echo "kullanim: $0 {region|region-clip|window|full}" ;;
esac
