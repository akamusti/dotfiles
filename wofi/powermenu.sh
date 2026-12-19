#!/bin/bash
secim=$(printf "Kilitle\nCikis\nUyku\nHibernate\nYeniden Baslat\nKapat" | wofi --dmenu --prompt "Guc")
case "$secim" in
  Kilitle) hyprlock ;;
  Cikis) hyprctl dispatch exit ;;
  Uyku) hyprlock & sleep 1; systemctl suspend ;;
  Hibernate) hyprlock & sleep 1; systemctl hibernate ;;
  "Yeniden Baslat") systemctl reboot ;;
  Kapat) systemctl poweroff ;;
esac
