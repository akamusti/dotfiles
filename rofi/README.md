# Golden Hour · Rofi

Orman yeşili, krem ve bal tonlarıyla adi1090x Type 6 / Style 1 yerleşiminden
uyarlanmış, solda kişisel görsel ve sağda arama listesi olan Rofi teması.
Rofi 2.0+ kullanılır. Hyprland oturumu Wayland’dır; Rofi, Flameshot ile
odak çakışmaması için Xwayland üzerinde normal ve yüzen pencere olarak açılır.
Bu pencere kuralları `hypr/hyprland.lua` ve `.conf` içinde bulunur.

## Kendi görselini koy

**Bu depoda karakter görseli yok. Kendi sevdiğin çizimi veya fotoğrafı sen ekle.**
Görsel olmadan da tema, küçük bir yüz ve koyu yeşil arka planıyla çalışır.

1. `~/.config/rofi/images/` klasörünü oluştur.
2. Görselini `portrait.jpg` veya `portrait.png` adıyla buraya koy.
3. Başlatıcıyı kapatıp tekrar aç. Başka ayar gerekmez.

```bash
mkdir -p ~/.config/rofi/images
cp /kendi/gorselinin/yolu.png ~/.config/rofi/images/portrait.png
```

İki dosya da varsa JPG kullanılır. Dikey bir görsel ve ortalanmış karakter,
sol panelde daha iyi görünür. Görsel paneli resmi oranını koruyarak yüksekliğe
göre ölçekler; geniş görsellerin kenarları panel dışında kalabilir.

`images/` içeriği `.gitignore` ile hariç tutulur; kendi görsellerini GitHub'a
push etmen gerekmez. Başkasının çizimini kullanıyorsan sanatçı bilgisini
ayrıca sakla. Kişisel görsellerin lisansı bu temanın lisansından ayrıdır.

## Kullanım

| Kısayol | İşlem |
| --- | --- |
| Super+D / Super+Space | Uygulamalar |
| Super+Shift+V | Pano geçmişi |
| Super+X | Güç menüsü |
| Super+K | Aranabilir Hyprland kısayolları |
| Ctrl+Tab / Alt+Sağ | Sonraki bölüm |
| Ctrl+Shift+Tab / Alt+Sol | Önceki bölüm |
| Enter | Seçimi aç / panoya kopyala |
| Esc | Kapat |
| Shift+Delete, pano bölümünde | Seçili pano kaydını sil |

Aynı başlatıcı kısayoluna tekrar basmak açık Rofi penceresini kapatır.
Bölüm düğmeleri fareyle de kullanılabilir. Pano seçimi panoya kopyalar;
hedef uygulamada Ctrl+V ile yapıştır. Görseller ve çok satırlı içerikler
`cliphist` üzerinden orijinal baytlarıyla kopyalanır.

```bash
~/.config/rofi/launcher.sh apps
~/.config/rofi/launcher.sh run
~/.config/rofi/launcher.sh files
~/.config/rofi/launcher.sh clipboard
~/.config/rofi/launcher.sh power
~/.config/rofi/launcher.sh keys
```

Güç menüsü, kilitleme dışındaki işlemler için ikinci bir onay ister.
İlk seçenek her zaman vazgeçmektir.

## Özelleştir

- `themes/colors.rasi`: Catppuccin Mocha paleti; lila seçim ve sarı vurgular.
- `themes/golden-hour.rasi`: boyut, boşluk, köşeler, font ve görsel paneli.
- `themes/menu.rasi`: güç menüsü ve kısayol listesinin sade düzeni.
- `config.rasi`: arama yöntemi, terminal, ikon teması ve bölüm adları.
- `launcher.sh`: yerel görselin adı ve bölüm komutları.

Başlatıcı başlık ve alt yazı olmadan, 700×360 piksel olarak ortalanır. Boyutları `golden-hour.rasi` içinden değiştirebilirsin.

## Bağımlılıklar

`rofi` (2.0+), Xwayland, `python3`, `cliphist`, `wl-clipboard`, `foot`, `hyprlock`,
`libnotify`, JetBrains Mono. Kısayol listesi `hyprctl -j binds` ile etkin
Hyprland oturumundan okunur; menünün kendisini Rofi çizer. Türkçe açıklamalar
ve Lua döngüleriyle oluşturulan masaüstü kısayolları da listelenir.

Arama; uygulama adı, genel adı ve anahtar kelimeleri eşleştirir. Başlatma
komutlarındaki ortak sarmalayıcılar (`env DESKTOPINTEGRATION=1` gibi)
arama sonuçlarını kirletmez. `sort: true` ile en iyi eşleşme ilk sıraya gelir.

Rofi açıkken Print ile Flameshot kullanılabilir. Rofi ve Flameshot yalnız
yüzen pencereler olarak açılır; masaüstü döşemesine katılmaz. Rofi’nin kendi
penceresini doğrudan PNG olarak almak için Alt+S de kullanılabilir.

## Kaynaklar ve lisans

- [Yerleşim: adi1090x Type 6 / Style 1](https://github.com/adi1090x/rofi/blob/master/files/launchers/type-6/style-1.rasi)
- Tema yerleşimi GPL-3.0 kapsamında uyarlanmıştır; `licenses/` dizinine bak.
