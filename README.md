> **Ana depo:** [akamusti/dotfiles (GitHub)](https://github.com/akamusti/dotfiles). [Tangled](https://tangled.org/akamusti.tngl.sh/dotfiles) yedek olarak tutulur.

# Musti'nin Hyprland dotfiles

Fedora + Hyprland + **foot** (ana terminal) + Catppuccin Mocha. KDE yanında
ikinci oturum olarak kurulu. Omarchy'nin düzlem mantığı (Super = pencere,
Super+Shift = uygulamalar, Super+Ctrl = paneller) bu repoya uyarlandı.

Tüm yollar `~` ile yazıldı, kullanıcı adından bağımsız.

## GitHub ve Tangled yedeği

GitHub ana depodur; Tangled aynı geçmişi tutan yedektir. Yerel `origin`
GitHub'dan okur, push sırasında iki depoya da gönderir. Bu ayar `.git/config`
içinde tutulduğu için yeni klonlara otomatik gelmez. Yeni klonda kurmak için:

```bash
git remote set-url origin git@github.com:akamusti/dotfiles.git
git config --replace-all remote.origin.pushurl git@github.com:akamusti/dotfiles.git
git config --add remote.origin.pushurl git@tangled.org:akamusti.tngl.sh/dotfiles
git remote -v
```

Sonrasında `git push origin main` iki depoyu da günceller; her iki hedefin
sonucunu kontrol et. SSH erişimi iki servis için de kurulmuş olmalıdır.
Codex oturumları için bu düzen [AGENTS.md](AGENTS.md) içinde de kayıtlıdır.

## Kurulum

```bash
git clone https://github.com/akamusti/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh            # paketler + configler + yedek + starship + dnf drop-in
./install.sh --dry-run  # sadece ne yapacağını göster
./install.sh --no-packages  # paketleri atla, sadece configleri yerleştir
```

`install.sh` şunları yapar:

1. Fedora COPR'dan (`lionheartp/Hyprland`) Hyprland ve paketleri kurar:
   `hyprland hyprpaper hyprlock hypridle flameshot jq hyprpicker foot
   dms rofi hokum grim slurp cliphist wl-clipboard playerctl
   brightnessctl wireplumber pavucontrol htop btop dolphin ...`
   (starship Fedora'da olmadığından resmi binary'si `~/.local/bin`'e kurulur.)
2. Varsa mevcut `~/.config/<uygulama>` klasörlerini
   `~/.config-backup/<tarih>/` altına **yedekler**, sonra repodaki
   configleri kopyalar (fazladan dosyalarınız, örn. foot'un
   `dank-colors.ini`si, silinmez).
3. Scriptlere `+x` verir, `starship` satırını `~/.bashrc`'ye ekler,
   `~/.config/xdg-terminals.list` ile varsayılan terminali **foot** yapar,
   Dolphin'ı varsayılan dosya yöneticisi yapar,
   DNF drop-in'ini `/etc/dnf/dnf.conf.d/40-musti.conf` olarak kurar.

Oturumu kapat, giriş ekranında **Hyprland**'i seç, gir. Her şey
`exec-once` ile kendiliğinden başlar. Açılışta her kısayolu görmek için:
**SUPER + K**.

Manuel kurulumu tercih edenler için (install.sh'siz):

```bash
sudo dnf copr enable lionheartp/Hyprland
sudo dnf install hyprland hyprpaper hyprlock hypridle flameshot jq hyprpicker \
  xdg-desktop-portal-hyprland xdg-desktop-portal-gtk \
  dms rofi hokum foot \
  grim slurp cliphist wl-clipboard \
  playerctl brightnessctl libnotify wireplumber \
  network-manager-applet nm-connection-editor blueman bluez \
  pavucontrol htop btop upower rfkill \
  qt6-qtwayland jetbrains-mono-fonts fontawesome-fonts dolphin dolphin-plugins
cp -r ~/dotfiles/hypr ~/dotfiles/DankMaterialShell ~/dotfiles/rofi ~/dotfiles/foot ~/dotfiles/hokum \
  ~/dotfiles/starship ~/dotfiles/btop ~/dotfiles/xdg-desktop-portal \
  ~/dotfiles/gtk-3.0 ~/dotfiles/gtk-4.0 ~/.config/
cp ~/dotfiles/foot/xdg-terminals.list ~/.config/
xdg-mime default org.kde.dolphin.desktop inode/directory application/x-directory
chmod +x ~/.config/hypr/*.sh ~/.config/rofi/launcher.sh ~/.config/rofi/scripts/*
echo 'eval "$(starship init bash)"' >> ~/.bashrc
# starship Fedora reposunda yok; binary: curl -fLo /tmp/starship.tar.gz https://github.com/starship/starship/releases/latest/download/starship-$(uname -m)-unknown-linux-gnu.tar.gz && tar -xzf /tmp/starship.tar.gz -C ~/.local/bin starship
sudo install -Dm644 ~/dotfiles/dnf/40-musti.conf /etc/dnf/dnf.conf.d/40-musti.conf
```

Opsiyonel (eksikse ilgili tuş sadece bildirim gösterir):

```bash
sudo dnf install kitty gnome-calculator guvcview thunderbird wdisplays
sudo systemctl enable --now bluetooth
```

### Önemli notlar

- KDE spin `tuned` kullanır; `power-profiles-daemon` **kurma** (çakışır).
  Pil düğmesi tuned ile çalışır.
- Polkit ajanı KDE'den gelir. KDE'siz minimal kurulumda `hyprland.conf`'taki
  polkit satırını `hyprpolkitagent`'e çevir.
- **Helium/Chromium çerezleri gelmiyorsa:** cookie ve parola anahtarı
  KWallet'te tutuluyor. Zincir üç katmanlı ve hepsi hazır olmalı:
  plasmalogin PAM'i (`pam_kwallet5.so`, Fedora varsayılanında var)
  login'de cüzdan kilidini açıp `ksecretd --pam-login`'i başlatır;
  `exec-once = kwalletd6` daemon'ı da hazır tutar; Helium anahtarı
  secret service üzerinden oradan alır. Taze açılış testi yapıldı:
  yeni çerezler cüzdan anahtarıyla (v11) yazılıyor.
  **Dikkat:** anahtar yokken açılan Helium, çözemediği eski
  çerezleri başlangıçta siler (yaşandı, geri dönüşü yok) — cüzdan
  hazır olmadan Helium'u ilk kez açma. Kayıtlı parolalar da aynı
  anahtarla korunur.
- NVIDIA kart için RPM Fusion'dan `akmod-nvidia` gerekir.
- `hyprland-portals.conf` sadece Hyprland oturumunda okunur; Plasma
  oturumunun portal ayarı etkilenmez. XDPH kurulu değilse ekran paylaşımı
  çalışmaz (dosya seçici için `xdg-desktop-portal-gtk` gerekir).
  Dosya seçicide GTK kullanılır; KDE seçiciyle Ardia'da seçilen dosyalar
  sitelere eklenmiyordu, GTK'ye geçilerek yüklemenin çalıştığı doğrulandı.
- `hyprland.lua` varsa Hyprland 0.55+ `.conf`'u **okumaz**. İki dosya da
  repoda senkron tutulur; birini değiştirirken diğerini de değiştir.

## Kaldırma

1. Oturumu kapat, **Plasma (KDE)** ile gir.
2. Sadece Hyprland katmanını kaldır (font, bluetooth altyapısı,
   qt6-qtwayland gibi KDE'nin de kullandıklarını bırak):

```bash
sudo dnf remove hyprland hyprpaper hyprlock hypridle flameshot jq hyprpicker \
  xdg-desktop-portal-hyprland xdg-desktop-portal-gtk \
  dms rofi hokum foot \
  grim slurp cliphist wl-clipboard \
  playerctl brightnessctl \
  network-manager-applet nm-connection-editor blueman \
  pavucontrol dolphin dolphin-plugins wdisplays guvcview
sudo dnf copr disable lionheartp/Hyprland
sudo dnf copr disable avengemedia/dms
# Eski swaync kuruluysa kaldir (hokum ayni bus adini kullanir, cakisir):
# sudo dnf remove SwayNotificationCenter
sudo rm -f /etc/dnf/dnf.conf.d/40-musti.conf
```

3. Configleri yedekle (veya sil):

```bash
mkdir -p ~/.config-bak
mv ~/.config/hypr ~/.config/DankMaterialShell ~/.config/rofi ~/.config/foot ~/.config/kitty ~/.config/hokum \
  ~/.config/starship ~/.config/btop ~/.config/xdg-desktop-portal \
  ~/.config/gtk-3.0 ~/.config/gtk-4.0 ~/.config-bak/
# .bashrc'den eval "$(starship init bash)" satırını da çıkar.
# ~/.config-backup/ altındaki kurulum öncesi yedekler durur.
```

4. Güç profilini değiştirdiysen geri al: `tuned-adm profile balanced`

`~/Pictures` altındaki ekran görüntüleri silinmez, durur.

## Kısayollar

SUPER = Win tuşu. Etkin Hyprland kısayolları Rofi içinde **SUPER + K** ile açılır
([hypr/keybinds.sh](hypr/keybinds.sh)). Tuş tanımlarındaki Türkçe açıklamalar listede gösterilir;
tuş adı veya işlem açıklamasıyla arama yapılabilir. Lua ve `.conf`
yapılandırmalarında aynı açıklamalar korunur.

### Düzlem mantığı

| Düzlem | Ne | Örnek |
|---|---|---|
| `SUPER + tuş` | Pencere / sistem | `SUPER + Q` kapat, `SUPER + F` tam ekran |
| `SUPER + SHIFT + tuş` | Uygulamalar | `SUPER + SHIFT + B` tarayıcı, `+ E` dosyalar |
| `SUPER + CTRL + tuş` | Paneller | `SUPER + CTRL + A` ses, `+ N` Wi-Fi |
| `SUPER + CTRL + ALT + tuş` | Hızlı işlemler | `SUPER + CTRL + ALT + C` renk seçici |

Hex'in çift kısayol kayıtlarını önlemek için `hypr/hex-shortcuts.sh` girişte
Labs › Compositor shortcuts (`labs.compositor_shortcuts`) seçeneğini açar.
Hex 3.8.1 ve Hyprland 0.57+ üzerinde doğrulandı: kayıtlı tuşlar doğrudan
compositor üzerinden bağlanır; eski/yeni portal adları çift görünmez.
Bu deneysel seçenek tuş atamalarını değiştirmez; mevcut `ALT + Space`
komutu da aynı kalır. Protokolü sunmayan masaüstlerinde Hex portal yöntemine
geri döner. Ayrıntılar: [Hex Linux kısayol belgeleri](https://github.com/anomalyco/hex/blob/v3.8.1/docs/linux.md).

### Sistem ve pencereler (SUPER)

| Tuş | İş |
|---|---|
| SUPER + Return / T, ALT + Return | Terminal (**foot**) |
| SUPER + CTRL + Return | İkinci terminal (kitty, kuruluysa) |
| SUPER + D / Space | Uygulama başlatıcı (Rofi · Golden Hour) |
| ALT + Space | **Hex dikte başlat/durdur** (`hex dictation toggle`, `hex.service` login'de çalışır) |
| SUPER + K | Rofi kısayol ekranı (etkin Hyprland tuşları) |
| SUPER + Q, ALT + Q | Pencereyi kapat |
| SUPER + X | Güç menüsü (Rofi, onaylı) |
| SUPER + SHIFT + M | Oturumu kapat (Hyprland'den çıkış) |
| SUPER + L | Ekran kilidi (hyprlock) |
| SUPER + N | Hokum penceresi (bildirimler + ses + Bluetooth) |
| SUPER + SHIFT + R | Hyprland + hyprpaper'ı yenile (DMS ve hokum config'i canlı uygular) |
| SUPER + SHIFT + V | Pano geçmişi (Rofi + cliphist) |
| SUPER + F | Tam ekran |
| SUPER + SHIFT + F | Maksimize (tile düzeninde büyüt) |
| SUPER + V | Yüzer/gezer pencere |
| SUPER + P | Pseudotile |
| SUPER + J | Split yönünü değiştir |
| SUPER + S | Scratchpad'i aç/kapat (özel alan) |
| SUPER + SHIFT + S | Pencereyi scratchpad'e al |
| SUPER + ← ↑ → ↓ | Odak değiştir |
| SUPER + SHIFT + ← ↑ → ↓ | Pencereyi taşı |
| SUPER + CTRL + ← ↑ → ↓ | Pencereyi 10px büyüt/küçült |
| SUPER + fare tekerleği | Workspace değiştir |
| SUPER + sol sürükle / sağ sürükle | Pencereyi taşı / boyutlandır |
| SUPER + 1..9, 0 | Workspace 1..10 |
| SUPER + SHIFT + 1..9, 0 | Pencereyi workspace'e taşı |

Masaüstü değiştirildiğinde açık scratchpad otomatik gizlenir; içindeki
uygulamalar çalışmaya devam eder. SUPER+S ile tekrar açılabilir.

Rofi tasarımı ve kendi karakter görselini ekleme: [rofi/README.md](rofi/README.md).
Görseller yerelde tutulur; depoya dahil edilmez.

### Uygulamalar (SUPER + SHIFT)

| Tuş | İş |
|---|---|
| SUPER + SHIFT + Return / B | Tarayıcı (varsayılan tarayıcı) |
| SUPER + SHIFT + E | Dolphin dosya yöneticisi |
| SUPER + SHIFT + C | Hesap makinesi |
| SUPER + SHIFT + Escape | Sistem izleme (foot içinde btop, yoksa htop) |

Btop süreçleri ağaç görünümünde açar (`btop/btop.conf`, `proc_tree = true`);
alt süreçler bağlı oldukları uygulamanın altında görünür.

Fallback zincirleri [hypr/launch.sh](hypr/launch.sh) içinde tek yerden
yönetilir: uygulama yoksa OSD bildirimi verir.

### Paneller (SUPER + CTRL)

| Tuş | İş |
|---|---|
| SUPER + CTRL + A | Ses denetimi (pavucontrol) |
| SUPER + CTRL + N | Wi-Fi bağlantı düzenleyici |
| SUPER + CTRL + B | Bluetooth yöneticisi (blueman) |
| SUPER + CTRL + P | Telefon menüsü (KDE Connect) |
| SUPER + CTRL + ALT + C | Renk seçici (hyprpicker, panoya kopyalar) |

### Telefon: KDE Connect

`SUPER+CTRL+P` Rofi telefon menüsünü açar. Eşleşmiş ve erişilebilir cihaz
tekse doğrudan işlemler gösterilir; birden fazlaysa önce cihaz seçilir.
Dosya gönderme, panodaki metni/linki gönderme, telefonu çaldırma,
cihazları yenileme ve eşleştirme ayarları menüde bulunur.
Pano yalnızca ilgili menü işlemi seçilince okunup gönderilir.
Hyprland başlangıcında `kdeconnect-indicator` DMS tepsisine eklenir;
arka plan servisi D-Bus üzerinden etkinleşir.

İlk bağlantıda iki cihazı aynı yerel ağa bağla, telefonda KDE Connect'i
aç ve bilgisayardaki KDE Connect ayarlarından eşleştir.
iPhone'da Ayarlar → KDE Connect → Yerel Ağ izni açık olmalı.
iOS arka plan bağlantısını sınırlar; aktarım sırasında uygulamayı ön planda
tutmak gerekebilir. Android'deki bildirim/SMS özelliklerinin tamamı iOS'ta
yoktur. Bkz. [KDE Connect iOS sınırlamaları](https://userbase.kde.org/KDEConnect#iOS).

Güvenlik duvarı bağlantıyı engelliyorsa önce `firewall-cmd --get-active-zones`
ile bölgeyi kontrol et. Yalnızca güvendiğin yerel ağın bölgesinde
`kdeconnect` servisine izin ver; kurulum script'i ağ izinlerini değiştirmez.
Eşleşme anahtarları ve kişisel cihaz ayarları repoya alınmaz.

### Ekran görüntüsü

| Tuş | İş |
|---|---|
| Print | Bölge seç, flameshot editörü ile düzenle (çizim/metin/kaydet/kopyala) |
| SHIFT + Print | Bölgeyi panoya kopyala |
| SUPER + Print | Pencereyi panoya kopyala |
| SUPER + SHIFT + Print | Tam ekranı `~/Pictures` altına kaydet |

Araç [hypr/screenshot.sh](hypr/screenshot.sh): bölge/pencere `flameshot gui`,
tam ekran `flameshot full`. Pencere geometrisi `hyprctl activewindow` + `jq`
ile alınır. grim/slurp paketleri flameshot'ın Wayland arka ucunun
bağımlılığı olarak kalıyor; swappy ve hyprshot kaldırıldı. Flameshot'ın
kendi ayarı `~/.config/flameshot/` altındadır, repo ezmez. Rofi ve Flameshot
yüzen pencere kurallarıyla masaüstü düzenini bölmez; Rofi ekran yakalama
sırasında odağı Flameshot’a bırakabilir.

### Laptop Fn tuşları (F1..F12)

Fn, işletim sistemine modifier olarak görünmez; çekirdek onu `XF86*`
tuşuna çevirir. Bu yüzden bind'ler `XF86*` üzerinden
[hypr/fn-osd.sh](hypr/fn-osd.sh) yardımıyla OSD bildirimli çalışır: ses,
mikrofon, ekran/klavye parlaklığı, medya, Wi-Fi/uçak modu/bluetooth,
touchpad, ekran çıkışı, hesap makinesi, kilit/uyku/hibernate, pil.
Ses ve parlaklığın Lua tarafı `vol-osd.sh` / `bri-osd.sh` kullanır.

### Bas-konuş (Discord PTT çözümü)

Wayland'da Discord, odak dışındayken global tuşu göremez. Çözüm sistem
seviyesinde: **sol ALT basılıyken mikrofon açık, bırakınca kapalı**
(`bind` + `bindr`, `fn-osd.sh ptt-on/ptt-off`). Açılışta mic kapalı başlar.

- Discord'da **Girdi Modu = "Ses Etkinliği"** yap, Discord içi PTT atamasını kaldır.
- Tuşu değiştirmek için `hyprland.conf`'taki PTT bloğunda `code:64` yazan
  iki satırı değiştir (64 = sol ALT).
- Sağ ALT (AltGr) TR klavyede karakter yazdığı için atanmadı.

### Bar: DMS (DankMaterialShell / quickshell)

Bar waybar yerine **DMS**'dir (quickshell üstünde hazır kabuk, COPR
`avengemedia/dms`). Eski waybar'ın aksine her simge **popup** açar;
uygulama penceresi açan tıklama yok.

| Öğe | Tıklama |
|---|---|
| Kontrol merkezi düğmesi (sağdaki kaydırıcılı simge) | Ses kaydırıcısı + çıkış/mikrofon cihazları, Bluetooth, ağ, parlaklık popup'ı |
| Saat | Takvim popup'ı |
| Müzik | Medya popup'ı (oynat/duraklat, parça) |
| Pil | Pil/güç popup'ı (yüzde, güç profili) |
| Sistem monitörü (sysmon) | Tek widget'ta CPU ve RAM kullanım halkaları; tıklayınca işlem listesi |
| Pano düğmesi | Pano geçmişi popup'ı |
| Güncelleme düğmesi (systemUpdate) | Sistem güncellemelerini sayar; popup'tan güncelleme kontrolü ve "Tümünü Güncelle" işlemi |
| Güç düğmesi (powerMenuButton) | Güç menüsü popup'ı |
| Başlatıcı düğmesi | DMS başlatıcı (klavye: SUPER+D / Space ile Rofi) |
| Workspace'ler / odak penceresi | Sol tarafta, tıklanabilir |

DMS 2.2 kontrol merkezi iki sayfadır. İlk sayfada parlaklık, ses,
Wi-Fi, Bluetooth, ekran görüntüsü, rahatsız etmeyin, uyanık tutma ve pil;
ikinci sayfada ses çıkışı/girişi, koyu/gece modu, uçak modu, disk ve
çalışan uygulamalar bulunur. Alttaki noktalardan veya Ctrl+PgUp/PgDn ile
sayfa değiştirilir. Düzenleme paneli ızgaranın yanında açılır.
Barın sistem monitörü yalnızca CPU ve RAM gösterir; ağ metriği eklenmez.

Bu kurulumda DMS'yi yeniden başlatmak için
`systemctl --user restart dms-shell.service` kullanılır. `dms restart`,
ayrık başlattığı yeni süreç geçici servisin kapanmasıyla sonlanabildiği
için barı geri getirmeyebilir.

Renk teması: `custom` tema, [DankMaterialShell/themes/mocha.json](DankMaterialShell/themes/mocha.json)
(Catppuccin Mocha'nın Material rollerine eşlenmiş hali: primary `#cba6f7`,
surface `#1e1e2e`, surfaceVariant `#313244`, secondary `#89b4fa`...).
DMS bu temadan GTK/Qt/Firefox renklerini de matugen şablonlarıyla üretir.
Tema dosyası `~/.config/DankMaterialShell/themes/mocha.json` olarak kurulur.

İmleç için tek kaynak DMS ayarlarındaki `cursorSettings` alanıdır.
`hypr/apply-cursor.py`, Hyprland açıldığında ve config yenilendiğinde
kaydedilmiş seçimi `hyprctl setcursor` ile uygular; GTK, Xresources ve
D-Bus/systemd uygulama ortamını da aynı seçime eşitler. UWSM gerekmez.
Ana config içinde sabit bir imleç teması zorlanmaz. Açık uygulamalardan
eski imleci önbelleğe alanları bir kez kapatıp açmak gerekebilir.

İmleç teması deposu (isteğe bağlı): [akamusti/MacOS-TahoeX-Cursor](https://github.com/akamusti/MacOS-TahoeX-Cursor)
— macOS Tahoe esinli Xcursor teması. İsteyen kurup DMS ayarından
(`cursorSettings.theme: MacOS-TahoeX-Cursor`) etkinleştirebilir:

```bash
git clone https://github.com/akamusti/MacOS-TahoeX-Cursor ~/.icons/MacOS-TahoeX-Cursor
# sonra DMS ayarlarından imleç temasını MacOS-TahoeX-Cursor seç
# (veya KDE'de: plasma-apply-cursortheme MacOS-TahoeX-Cursor)
```

Varsayılan kurulum yukarıdaki gibi `MacOS-Tahoe-Cursor` (33) kullanır;
TahoeX'i seçersen DMS seçimi bir sonraki açılışta da uygulanır.

Ayar: [DankMaterialShell/settings.json](DankMaterialShell/settings.json)
(canlıdaki config'ten alındı, şu değişikliklerle: hava durumu ve
bildirim düğmesi kaldırıldı — bildirimler hokum'da — güç düğmesi
eklendi). Başlangıç sırası önemli: hokum `systemd --user` servisinden
login'de kalkar, DMS sonra açılır (`exec-once` artık
`systemd-run --user --unit=dms-shell -p Restart=on-failure ... dms run`;
paketli `dms.service`'i kullanma, `BusName=org.freedesktop.Notifications`
istediği için hokum'la çakışır). DMS'in
bildirim sunucusu hokum adı aldığı için "zaten kayıtlı" deyip nazikçe
geri çekilir, DMS çökmez (canlıda doğrulandı). Hokum'u exec-once'a da
koyma: çift instance systemd servisini failed'e düşürür (yaşandı).
DMS 2.1.2'dan önce bildirim sunucusunu kapatacak ayar yoktu; güncel sürümde
de Hokum ile DMS'in bildirim sunucusu arasında bus çakışması olmaması için
paketli `dms.service` kullanılmaz. Bar `dms-shell.service` transient unit'i
olarak açılır ve çökünce `Restart=on-failure` ile geri kalkar. Güç profili hâlâ Fn tuşlarından ve pil bilgisinden
döndürülür; KDE spin tuned kullandığı için power-profiles-daemon kurma.

## Terminal: foot (ana) ve kitty (ikinci)

Ana terminal **foot**'tur (`foot/foot.ini`): SUPER+Return ve
`xdg-terminals.list` üzerinden varsayılan terminal olarak foot kullanılır.
Eski canlı foot ayarınızdaki
JetBrains Mono 11pt, alfa 0.92 ve padding korunmuştur.

| Tuş (foot) | İş |
|---|---|
| CTRL + SHIFT + C / V | Kopyala / yapıştır |
| SHIFT + Insert, orta tık | Birincil yapıştır |
| CTRL + SHIFT + K / J | Bir satır yukarı/aşağı kaydır |
| SHIFT + PageUp / PageDown | Bir sayfa kaydır |
| CTRL + SHIFT + Home / End | Kaydırma geçmişinin başına/sonuna |
| CTRL + SHIFT + R | Arama başlat |
| CTRL + SHIFT + O | URL'leri göster |
| CTRL + SHIFT + N | Yeni terminal |
| CTRL + SHIFT + Q | Terminali kapat |
| CTRL + SHIFT + (+ / − / 0) | Yazı boyutunu büyüt / küçült / sıfırla |
| CTRL + tekerlek | Yazı boyutunu değiştir |

kitty ikinci terminal olarak tutulur (SUPER+CTRL+Return); kısayolları
eski tablodaki gibi (`kitty/kitty.conf`): SUPER+C/V kopyala/yapıştır,
CTRL+SHIFT+K/J kaydır, CTRL+SHIFT+T/Q sekme, CTRL+SHIFT+↑/↓ yazı boyutu.
Renkler `kitty/theme.conf`'dadır (Mocha). `kitty/dank-*.conf` ve
`dark-theme.auto.conf` kullanılmayan alternatif temalardır, include
edilmezler.

## Tema

**Tek renk kaynağı:** [theme-sync/palettes/mocha.toml](theme-sync/palettes/mocha.toml).
DMS, Hokum, Rofi, foot, kitty ve Hyprland pencere kenarlıkları bu paletten
üretilir. Rofi'nin Golden Hour yerleşimi ve kişisel görseli korunur;
renkleri Mocha ile eşleşir. GTK/Qt, hyprlock ve starship bu komutun kapsamı dışındadır.

```bash
# Kurulumdan sonra (~/.local/bin PATH içinde olmalı):
theme-apply mocha --dry-run   # değişecek dosyaları göster
theme-apply mocha --reload    # uygula; Hyprland'i de yenile
# Komut PATH'te yoksa: ~/.config/theme-sync/theme-apply mocha --reload
```

Paleti `~/.config/theme-sync/palettes/mocha.toml` içinde düzenle, ardından
komutu çalıştır. Yeni bir palet için bu dosyayı örneğin `rose.toml` adıyla
kopyalayıp 17 rengini değiştir; `theme-apply rose --reload` ile uygula.
Renkler `#RRGGBB` biçiminde olmalıdır. Çıktı dosyalarının `mocha` adları
uyumluluk için sabit kalır; içlerindeki renkler seçilen palete göre değişir.
Üretilen renk dosyalarında elle yaptığın değişiklikler sonraki uygulamada
yenilenir. Yerleşim şablonları `theme-sync/templates/` altındadır.

Komut foot ve Hyprland'de yalnızca renk alanlarını, DMS ayarlarında yalnızca
özel tema seçimini, Hokum ayarlarında yalnızca tema seçimini günceller.
Font, saydamlık, kısayol ve panel düzeni korunur. Tüm girdiler yazmadan önce
okunur ve doğrulanır. Beklenen renk alanları yoksa işlem hata vererek durur.
Değişen mevcut dosyalar `~/.config/theme-sync/backups/<tarih>/` altında
yedeklenir; geri almak için ilgili yedek dosyaları aynı göreli yollarla
`~/.config/` altına kopyala. Her dosya atomik değiştirilir; tüm dosyalar
tek bir işlem değildir, yazma hatasında yedekten geri dönülebilir.

Rofi yeni açılışta, Hyprland `--reload` ile uygular. Açık foot/kitty
pencerelerini yeniden açmak gerekebilir. DMS ve Hokum canlı dosya yenilemesini
kontrol et; gerekirse `systemctl --user restart dms-shell.service hokum.service`
çalıştır. Komut bu servisleri otomatik yeniden başlatmaz.

Depodaki çıktıları güncellemek için:

```bash
./theme-sync/theme-apply mocha --repo
python3 -m unittest discover -s theme-sync/tests
```

`--repo` oturuma dokunmaz ve depo içinde yedek oluşturmaz. Normal uygulama
`XDG_CONFIG_HOME` değerini kullanır; `--target /gecici/config` ile başka bir
config ağacında denenebilir. Python 3.11+ dışında ek bağımlılık gerekmez.

Blur HyprMod'un ürettiği `hyprland-gui.conf`'ta bir ara kapalıydı;
artık açık (size 8, 2 pass) ve gaps ana config'le aynı (6/14).

## Bildirimler: Hokum (swaync gitti)

Bildirim daemon'u **Hokum**'dur (`systemd --user hokum.service`,
`systemctl --user enable hokum.service` ile login'de başlar; ayrıca
ilk bildirimde D-Bus activation ile de kalkar). exec-once'a ayrıca
koyma, çift instance failed üretir. swaync kaldırıldı: iki daemon aynı
`org.freedesktop.Notifications` adını kullanamadığı için çakışıyordu.
Kurulu swaync paketini silmek için: `sudo dnf remove SwayNotificationCenter`

- Config: [hokum/config.kdl](hokum/config.kdl)
  (`theme "mocha"`, behaviour: sağ üst, 4 sn, azami 5 kart, hover'da
  duraklat, karanlık, 24h saat) + [hokum/themes/mocha.kdl](hokum/themes/mocha.kdl)
  (Capsule yerleşimi + Mocha paleti, kritik bildirimde kırmızı).
  Canlı config'deki `stay 4` + `appearance "dark"` korundu.
- Not: Kurulu hokum 0.1.3, dev dokümanındaki `clock`/`sound`/`modules`
  anahtarlarını bilmiyor; config bu sürüme göre yazıldı (`hokum check`
  ile doğrulandı). Ses/Bluetooth panelleri bu sürümde varsayılan açık,
  fn-osd OSD bildirimleri ilerleme çubuklu kart olarak yine görünür.
- SUPER + N hokum penceresini açar. (DMS'in kendi bildirim düğmesi kaldırıldı, çakışmasın diye.)
  `hokum dnd toggle` ile Rahatsız Etme, `hokum dismiss --all` ile
  kartları temizleyebilirsin. Ayarı `hokum check` ile doğrulayabilirsin.
- Fedora paketi repoda var: `sudo dnf install hokum` (install.sh kurar,
  `systemctl --user enable --now hokum.service` yapar).

## Repo yapısı

```
hypr/            Hyprland: conf + lua (senkron), hypridle, hyprlock,
                 hyprpaper, OSD scriptleri, launch/keybinds/reload scriptleri
foot/            Ana terminal config'i + xdg-terminals.list
kitty/           İkinci terminal config'i (ayrı kurmak istersen)
btop/            Sistem izleme: süreç ağacı görünümü
DankMaterialShell/  Bar (DMS/quickshell): settings.json
hokum/                  Bildirimler: config.kdl + themes/mocha.kdl
Dolphin           KDE dosya yöneticisi (sistem paketi)
gtk-3.0/ gtk-4.0/  GTK/Hyprland uyumu (Adwaita-dark, JetBrains Mono)
xdg-desktop-portal/  Ekran paylaşımı için portal tercihi
dnf/             DNF5 drop-in'i (/etc/dnf/dnf.conf.d/)
install.sh       Tek komutla kurulum (yedekli, --dry-run destekli)
```

## Notlar

- `hyprland.conf` (native) ve `hyprland.lua` senkron tutulur; Lua varsa
  o okunur. `hyprland-gui.conf/.lua` HyprMod çıktısıdır, elle düzeltildi.
- Scriptler `sh` ile çağrılır; ayrıca `install.sh` hepsine `+x` verir.
- Scriptler: `fn-osd.sh` (Fn tuşları), `vol-osd.sh`/`bri-osd.sh` (ses/
  parlaklık OSD, Lua tarafı), `launch.sh` (uygulama/panel kısayolları),
  `keybinds.sh` (SUPER+K sayfası), `reload.sh` (SUPER+SHIFT+R).
- Pencere kuralları: pavucontrol/blueman/nm-connection-editor/hesap
  makineleri vb. yüzer+ortalı açılır; PiP yüzer+pinli; uygulamaların
  maximize isteği bastırılır (tile düzeni bozulmasın).
- Duvar kağıdı repo içindedir: `hypr/wallpaper.png` (2560x1440, Mocha).
  hyprlock artık aynı duvar kağıdını bulanık arka plan olarak kullanır.
- Idle: 5 dk kilit → 5,5 dk ekran kapat → 15 dk suspend; uyanışta DPMS açılır.
- Starship: dizin, git dalı/durumu, uzun komut süresi, arka plan
  işleri ve karakter; kullanıcı adı yalnızca root/SSH'da görünür.

## Nuclear

Müzik uygulaması için aynı Catppuccin Mocha paleti: [kurulum ve tema](nuclear/README.md).
