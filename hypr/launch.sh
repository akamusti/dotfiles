#!/bin/bash
# launch.sh — kisayollardan cagrilan uygulamalar, tek yerden fallback zinciri.
# hyprland.conf/.lua SUPER+SHIFT+B/E/C, SUPER+CTRL+A/N/B, SUPER+CTRL+ALT+C ve
# SUPER+SHIFT+Escape baglari buraya gelir. Olmayan uygulama OSd bildirimi verir.

note() { notify-send -a OSD -t 1500 "$1"; }
first() { for c in "$@"; do command -v "$c" >/dev/null 2>&1 && { echo "$c"; return; }; done; }

case "$1" in
  browser)
    B=$(first firefox chromium google-chrome google-chrome-stable brave-browser)
    [ -n "$B" ] && exec "$B" || xdg-open https://duckduckgo.com >/dev/null 2>&1 & ;;
  files)
    F=$(first dolphin nautilus thunar pcmanfm-qt)
    [ -n "$F" ] && exec "$F" || note "Dosya yöneticisi yok (Dolphin kur)" ;;
  calc)
    C=$(first gnome-calculator kcalc qalculate-gtk)
    [ -n "$C" ] && exec "$C" || note "Hesap makinesi yok" ;;
  audio)   command -v pavucontrol >/dev/null && exec pavucontrol || note "pavucontrol yok" ;;
  wifi)    command -v nm-connection-editor >/dev/null && exec nm-connection-editor || note "nm-connection-editor yok" ;;
  bluetooth) command -v blueman-manager >/dev/null && exec blueman-manager || note "blueman yok" ;;
  picker)  command -v hyprpicker >/dev/null && exec hyprpicker --autocopy || note "hyprpicker yok" ;;
  monitor)
    M=$(first btop htop)
    [ -n "$M" ] && exec foot -e "$M" || note "btop/htop yok" ;;
  terminal) exec foot ;;
  *)
    echo "kullanim: $0 {browser|files|calc|audio|wifi|bluetooth|picker|monitor|terminal}" ;;
esac
