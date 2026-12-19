#!/bin/bash
# SUPER+SHIFT+R — Hyprland configini yenile + bar/bildirim/duvar kagidini taze baslat.
hyprctl reload
pkill -x waybar 2>/dev/null;       waybar  >/dev/null 2>&1 &
pkill -x swaync 2>/dev/null;       swaync  >/dev/null 2>&1 &
pkill -x hyprpaper 2>/dev/null;    hyprpaper >/dev/null 2>&1 &
notify-send -a OSD -r 9998 -t 1500 "Yeniden yüklendi"
