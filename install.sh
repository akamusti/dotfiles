#!/bin/bash
# install.sh — bu repodaki tum configleri ~/.config'e yerlestirir.
# Var olan configleri silmez: once ~/.config-backup/<tarih>/ altina yedekler.
# Kullanim: ./install.sh [--no-packages] [--dry-run]
set -euo pipefail

DRY=0; NOPKG=0
for a in "$@"; do
  case "$a" in
    --dry-run) DRY=1 ;;
    --no-packages) NOPKG=1 ;;
    -h|--help) sed -n '2,4p' "$0"; exit 0 ;;
    *) echo "Bilinmeyen secenek: $a"; exit 1 ;;
  esac
done

REPO="$(cd "$(dirname "$0")" && pwd)"
DIRS=(hypr DankMaterialShell rofi hokum starship foot kitty btop xdg-desktop-portal gtk-3.0 gtk-4.0 theme-sync)
STAMP="$(date +%F-%H%M%S)"
BACKUP="$HOME/.config-backup/$STAMP"

run() { if [ "$DRY" = 1 ]; then echo "[dry-run] $*"; else echo "+ $*"; "$@"; fi; }

# --- Paketler (Fedora) -------------------------------------------------------
PKGS="hyprland hyprpaper hyprlock hypridle flameshot jq python3 hyprpicker \
xdg-desktop-portal-hyprland xdg-desktop-portal-gtk \
dms rofi hokum hex foot \
grim slurp cliphist wl-clipboard \
playerctl brightnessctl libnotify wireplumber \
network-manager-applet nm-connection-editor blueman bluez kde-connect kdialog \
pavucontrol htop btop upower rfkill \
qt6-qtwayland jetbrains-mono-fonts fontawesome-fonts dolphin dolphin-plugins kf6-kwallet"
OPTIONAL="Burada olmayanlar sorun degil (ilgili tus OSd bildirimi verir): kitty gnome-calculator guvcview thunderbird wdisplays"

if [ "$NOPKG" = 0 ] && command -v dnf >/dev/null 2>&1; then
  if ! command -v Hyprland >/dev/null 2>&1 && [ "$DRY" = 0 ]; then
    run sudo dnf copr enable lionheartp/Hyprland -y
  fi
  # DMS (DankMaterialShell, quickshell tabanli bar) COPR'dan gelir
  if ! command -v dms >/dev/null 2>&1 && [ "$DRY" = 0 ]; then
    run sudo dnf copr enable avengemedia/dms -y
  fi
  # DMS evdev manager icin input grubu onerir (yoksa WIN uyari verir, kisayollar compositor'da)
  run sudo usermod -aG input "$USER"
  run sudo dnf install -y --skip-unavailable $PKGS
  run sudo systemctl enable --now bluetooth
  # starship Fedora reposunda yok; resmi binary'yi ~/.local/bin'e kur
  if ! command -v starship >/dev/null 2>&1; then
    if [ "$DRY" = 1 ]; then
      echo "[dry-run] starship binary -> ~/.local/bin/starship"
    else
      mkdir -p ~/.local/bin
      curl -fLo /tmp/starship.tar.gz "https://github.com/starship/starship/releases/latest/download/starship-$(uname -m)-unknown-linux-gnu.tar.gz" \
        && tar -xzf /tmp/starship.tar.gz -C ~/.local/bin starship && rm -f /tmp/starship.tar.gz \
        && echo "starship kuruldu: ~/.local/bin/starship"
    fi
  fi
  # swaync gitti: hokum ayni D-Bus adini kullanir, ikisi bir arada olamaz
  if rpm -q SwayNotificationCenter >/dev/null 2>&1; then
    run sudo dnf remove -y SwayNotificationCenter
  fi
  # waybar gitti: bar artik DMS (quickshell)
  if rpm -q waybar >/dev/null 2>&1; then
    run sudo dnf remove -y waybar
  fi
  run systemctl --user enable hokum.service
  run systemctl --user enable hex.service
else
  echo "Paket kurulumu atlandi (--no-packages ya da dnf yok)."
fi
echo "$OPTIONAL"

# --- Configler ---------------------------------------------------------------
run mkdir -p "$HOME/.config" "$HOME/Pictures"
for d in "${DIRS[@]}"; do
  [ -d "$REPO/$d" ] || continue
  if [ -e "$HOME/.config/$d" ]; then
    if [ "$DRY" = 1 ]; then
      echo "[dry-run] yedekle ~/.config/$d -> $BACKUP/$d ; kopyala $REPO/$d"
    else
      mkdir -p "$BACKUP/$d"
      cp -a "$HOME/.config/$d/." "$BACKUP/$d/"
      echo "yedek: ~/.config/$d -> $BACKUP/$d"
    fi
  fi
  if [ "$DRY" = 0 ]; then cp -r "$REPO/$d/." "$HOME/.config/$d/"; else echo "[dry-run] cp -r $REPO/$d/. ~/.config/$d/"; fi
done

# Ortak palet komutu; Python 3.11+ (Fedora) disinda bagimliligi yok.
run mkdir -p "$HOME/.local/bin"
run chmod +x "$HOME/.config/theme-sync/theme-apply"
run ln -sfn "$HOME/.config/theme-sync/theme-apply" "$HOME/.local/bin/theme-apply"

# Dolphin'in dosya yoneticisi MIME varsayilani olsun.
run xdg-mime default org.kde.dolphin.desktop inode/directory application/x-directory
# xdg-terminal-exec varsayilani foot olsun (uygulamalar)
run install -m644 "$REPO/foot/xdg-terminals.list" "$HOME/.config/xdg-terminals.list"

# Calistirilabilir scriptler (repoda mode kaybolsa bile)
if [ "$DRY" = 0 ]; then chmod +x "$HOME/.config/hypr/"*.sh "$HOME/.config/rofi/launcher.sh" "$HOME/.config/rofi/scripts/"*.sh "$HOME/.config/rofi/scripts/"*.py; fi

# starship -> bashrc (tek satir, tekrar eklemez; starship yoksa satiri ekleme, her shell hata verir)
if ! command -v starship >/dev/null 2>&1 && [ "$DRY" = 0 ]; then
  echo "UYARI: starship kurulu degil, ~/.bashrc'ye satir eklenmedi (dnf install starship)"
elif ! grep -q 'starship init' "$HOME/.bashrc" 2>/dev/null; then
  if [ "$DRY" = 1 ]; then echo '[dry-run] echo starship satiri >> ~/.bashrc';
  else echo 'eval "$(starship init bash)"' >> "$HOME/.bashrc"; echo "starship ~/.bashrc'ye eklendi"; fi
fi

# DNF drop-in (sudo gerektirir; yoksa atla)
if [ -f "$REPO/dnf/40-musti.conf" ]; then
  if [ "$DRY" = 1 ]; then echo "[dry-run] sudo install dnf drop-in";
  elif sudo -n true 2>/dev/null; then
    sudo install -Dm644 "$REPO/dnf/40-musti.conf" /etc/dnf/dnf.conf.d/40-musti.conf
    echo "dnf drop-in kuruldu"
  else echo "UYARI: dnf drop-in atlandi, sudo ile: sudo install -Dm644 dnf/40-musti.conf /etc/dnf/dnf.conf.d/"; fi
fi

cat <<EOF

Bitti. Oturumu kapatip giris ekraninda Hyprland'i sec.
SUPER+K kisayollari acar. Ana terminal: foot (SUPER+Return).
Notlar:
- KDE spin tuned kullanir; power-profiles-daemon KURMA (cakisir).
- Polkit ajani KDE'den gelir; KDE'siz kurulumda hyprland.conf polkit
  satirini hyprpolkitagent olarak degistir.
- NVIDIA icin RPM Fusion'dan akmod-nvidia gerekir.
- Yedekler: $BACKUP
EOF
