#!/bin/bash
# Hex'in eski ve yeni portal kimliklerini birlikte kaydetmesini onler.
# Kayitli tuslara ve Hyprland bind'larina dokunmaz (Alt+Space dahil).
set -euo pipefail

case ":${XDG_CURRENT_DESKTOP:-}:" in
  *:Hyprland:*) ;;
  *) exit 0 ;;
esac
command -v hex >/dev/null 2>&1 || exit 0

# Servisin hazir olmasini bekle; acik Hex varsa ikinci surec baslatmaz.
hex start >/dev/null
# Hyprland 0.57+ xx-hotkey-v1: her islev icin tek kayit, ayni tuslar.
# Protokol olmayan masaustlerinde Hex portal yontemine geri doner.
hex settings set labs.compositor_shortcuts true
