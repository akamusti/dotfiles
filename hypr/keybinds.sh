#!/bin/bash
# SUPER+K — kisayol sayfasi (wofi icinde aranabilir). Liste README ile ayni tutulur.
cat <<'EOF' | wofi --dmenu --prompt "Kısayollar — SUPER = Win" --width 760 --height 600
SUPER + Return / T        Terminal (foot)        |  SUPER + CTRL + Return  Terminal 2 (kitty)
SUPER + D / Space         Uygulama başlatıcı (wofi)
SUPER + K                 Bu sayfa
SUPER + Q                 Pencereyi kapat        |  SUPER + SHIFT + M      Oturumu kapat
SUPER + X                 Güç menüsü             |  SUPER + L              Ekran kilidi
SUPER + F                 Tam ekran              |  SUPER + SHIFT + F      Maksimize
SUPER + V                 Yüzer/tile             |  SUPER + P              Pseudotile
SUPER + J                 Split yönü değiştir    |  SUPER + S              Scratchpad (özel alan)
SUPER + SHIFT + S         Pencereyi scratchpad'e al
4 parmak sağa / sola      Workspace değiştir
4 parmak yukarı           Uygulama başlatıcı (wofi)
4 parmak aşağı            Scratchpad aç/kapat (magic)
SUPER + ←↑↓→              Odak değiştir
SUPER + SHIFT + ←↑↓→      Pencereyi taşı
SUPER + CTRL + ←↑↓→       Pencereyi yeniden boyutlandır
SUPER + 1..9,0            Workspace 1..10        |  SUPER + SHIFT + 1..0   Pencereyi taşı
SUPER + fare tekerleği    Workspace değiştir     |  SUPER + sürükle        Taşı / boyutlandır
ALT + Return / Q          Terminal / kapat (legacy)  |  ALT + Space  Hex dikte aç/kapat
                                                           
Uygulamalar (SUPER + SHIFT):
SHIFT + Return / B        Tarayıcı               |  SHIFT + E              Dosya yöneticisi
SHIFT + C                 Hesap makinesi         |  SHIFT + Escape         Sistem izleme (btop/htop)
                                                           
Paneller (SUPER + CTRL):
CTRL + A                  Ses (pavucontrol)      |  CTRL + N               Wi-Fi düzenleyici
CTRL + B                  Bluetooth yöneticisi   |  CTRL + ALT + C         Renk seçici (hyprpicker)
SUPER + N                 Bildirim merkezi       |  SUPER + SHIFT + V      Pano geçmişi
SUPER + SHIFT + R         Hyprland + barları yenile
                                                           
Ekran görüntüsü:
Print                     Bölge seç, flameshot editörü ile düzenle
SHIFT + Print             Bölge → pano
SUPER + Print             Pencere → pano         |  SUPER + SHIFT + Print  Tam ekran → dosya
                                                           
Terminal içi (foot): CTRL+SHIFT+C/V kopyala/yapıştır, CTRL+SHIFT+K/J kaydır,
CTRL+SHIFT+R arama, CTRL+SHIFT+O URL'ler, CTRL+SHIFT++/− font, CTRL+SHIFT+Q kapat
                                                           
Fn tuşları: ses, mikrofon, parlaklık, klavye ışığı, medya, Wi-Fi/uçak, Bluetooth,
touchpad, ekran, webcam, hesap makinesi, kilit/uyku/hibernate, pil (hepsi OSD'li)
EOF
