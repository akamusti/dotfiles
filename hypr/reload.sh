#!/bin/bash
# SUPER+SHIFT+R — Hyprland configini yenile + duvar kagidini taze baslat.
# DMS (quickshell) ve hokum config degisikliklerini kendiliginden uygular.
hyprctl reload
pkill -x hyprpaper 2>/dev/null;    hyprpaper >/dev/null 2>&1 &
notify-send -a OSD -r 9998 -t 1500 "Yeniden yüklendi"
