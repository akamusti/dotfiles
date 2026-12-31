local var_mainMod = "SUPER"

hl.config({
    binds = {
        -- Scratchpad must not cover the workspace the user switches to.
        hide_special_on_workspace_change = true,
    },
    cursor = {
        no_hardware_cursors = true,
    },
    -- NVIDIA (proprietary surucu) ince ayarlari
    -- (render.explicit_sync bu yukleyicide bilinmiyor, conf'ta duruyor)
    opengl = {
        nvidia_anti_flicker = 0,
    },
    input = {
        kb_layout = "tr,us",
        kb_options = "grp:alt_shift_toggle",
        follow_mouse = 1,
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
        },
    },
    general = {
        gaps_in = 6,
        gaps_out = 14,
        border_size = 2,
        col = {
            active_border = {
                colors = {"rgba(cba6f7ff)", "rgba(89b4faff)"},
                angle = 45,
            },
            inactive_border = "rgb(313244)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 12,
        active_opacity = 1.0,
        inactive_opacity = 0.93,
        blur = { enabled = true, size = 8, passes = 2 },
        shadow = { enabled = true, range = 4, render_power = 3 },
    },
    misc = {
    mouse_move_enables_dpms = true,
    key_press_enables_dpms = true,
        background_color = "rgb(1e1e2e)",
  disable_hyprland_logo = true,
    },
    animations = {
        enabled = true,
    },
})

hl.monitor({
    output = "",
    disabled = false,
    mode = "preferred",
    position = "auto",
    scale = 1,
})
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.curve("myBezier", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    bezier = "myBezier",
})
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 6,
    bezier = "myBezier",
})
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "default",
})
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 8,
    bezier = "default",
})
-- Duzlemler: SUPER=pencere/sistem, SUPER+SHIFT=uygulamalar,
-- SUPER+CTRL=paneller, SUPER+CTRL+ALT=hizli islemler (conf ile senkron).
-- Ana terminal foot; kitty ikinci terminal (SUPER+CTRL+Return).
hl.bind(var_mainMod .. " + Return", hl.dsp.exec_cmd("foot"), { description = "Terminali aç (foot)" })
hl.bind(var_mainMod .. " + T", hl.dsp.exec_cmd("foot"), { description = "Terminali aç (foot)" })
hl.bind("ALT + Return", hl.dsp.exec_cmd("foot"), { description = "Terminali aç (foot)" })
hl.bind(var_mainMod .. " + CTRL + Return", hl.dsp.exec_cmd("kitty"), { description = "İkinci terminali aç (kitty)" })
hl.bind(var_mainMod .. " + D", hl.dsp.exec_cmd("~/.config/rofi/launcher.sh apps"), { description = "Uygulama başlatıcıyı aç" })
hl.bind(var_mainMod .. " + Space", hl.dsp.exec_cmd("~/.config/rofi/launcher.sh apps"), { description = "Uygulama başlatıcıyı aç" })
hl.bind(var_mainMod .. " + K", hl.dsp.exec_cmd("sh ~/.config/hypr/keybinds.sh"), { description = "Kısayolları göster ve ara" })
hl.bind(var_mainMod .. " + Q", hl.dsp.window.close(), { description = "Pencereyi kapat" })
hl.bind(var_mainMod .. " + SHIFT + M", hl.dsp.exit(), { description = "Hyprland oturumunu kapat" })
hl.bind(var_mainMod .. " + F", hl.dsp.window.fullscreen(), { description = "Tam ekranı aç/kapat" })
hl.bind(var_mainMod .. " + SHIFT + F", hl.dsp.exec_cmd("hyprctl dispatch fullscreen 1"), { description = "Pencereyi maksimize et/geri al" })
hl.bind(var_mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }), { description = "Yüzer pencereyi aç/kapat" })
hl.bind(var_mainMod .. " + P", hl.dsp.window.pseudo(), { description = "Pseudotile düzenini aç/kapat" })
hl.bind(var_mainMod .. " + J", hl.dsp.layout("togglesplit"), { description = "Bölme yönünü değiştir" })
hl.bind(var_mainMod .. " + left", hl.dsp.focus({ direction = "left" }), { description = "Odağı sola taşı" })
hl.bind(var_mainMod .. " + right", hl.dsp.focus({ direction = "right" }), { description = "Odağı sağa taşı" })
hl.bind(var_mainMod .. " + up", hl.dsp.focus({ direction = "up" }), { description = "Odağı yukarı taşı" })
hl.bind(var_mainMod .. " + down", hl.dsp.focus({ direction = "down" }), { description = "Odağı aşağı taşı" })
hl.bind(var_mainMod .. " + SHIFT + left", hl.dsp.exec_cmd("hyprctl dispatch movewindow l"), { description = "Pencereyi sola taşı" })
hl.bind(var_mainMod .. " + SHIFT + right", hl.dsp.exec_cmd("hyprctl dispatch movewindow r"), { description = "Pencereyi sağa taşı" })
hl.bind(var_mainMod .. " + SHIFT + up", hl.dsp.exec_cmd("hyprctl dispatch movewindow u"), { description = "Pencereyi yukarı taşı" })
hl.bind(var_mainMod .. " + SHIFT + down", hl.dsp.exec_cmd("hyprctl dispatch movewindow d"), { description = "Pencereyi aşağı taşı" })
hl.bind(var_mainMod .. " + CTRL + left", hl.dsp.exec_cmd("hyprctl dispatch resizeactive -10 0"), { description = "Pencereyi yatayda küçült" })
hl.bind(var_mainMod .. " + CTRL + right", hl.dsp.exec_cmd("hyprctl dispatch resizeactive 10 0"), { description = "Pencereyi yatayda büyüt" })
hl.bind(var_mainMod .. " + CTRL + up", hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 -10"), { description = "Pencereyi dikeyde küçült" })
hl.bind(var_mainMod .. " + CTRL + down", hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 10"), { description = "Pencereyi dikeyde büyüt" })
for i = 1, 10 do
    local key = i % 10 -- 10 no'lu workspace "0" tusu
    hl.bind(var_mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Masaüstü " .. i .. ": geç" })
    hl.bind(var_mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }), { description = "Masaüstü " .. i .. ": pencereyi taşı" })
end
hl.bind(var_mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"), { description = "Scratchpad alanını aç/kapat" })
hl.bind(var_mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }), { description = "Pencereyi scratchpad alanına taşı" })
hl.bind(var_mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Sonraki masaüstüne geç" })
hl.bind(var_mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "Önceki masaüstüne geç" })
hl.bind(var_mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Pencereyi fareyle taşı" })
hl.bind(var_mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Pencereyi fareyle boyutlandır" })
local launch = "sh ~/.config/hypr/launch.sh "
hl.bind(var_mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd(launch .. "browser"), { description = "Tarayıcıyı aç" })
hl.bind(var_mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(launch .. "browser"), { description = "Tarayıcıyı aç" })
hl.bind(var_mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(launch .. "files"), { description = "Dosya yöneticisini aç" })
hl.bind(var_mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(launch .. "calc"), { description = "Hesap makinesini aç" })
hl.bind(var_mainMod .. " + SHIFT + Escape", hl.dsp.exec_cmd(launch .. "monitor"), { description = "Sistem izleyicisini aç" })
hl.bind(var_mainMod .. " + CTRL + A", hl.dsp.exec_cmd(launch .. "audio"), { description = "Ses denetimini aç" })
hl.bind(var_mainMod .. " + CTRL + N", hl.dsp.exec_cmd(launch .. "wifi"), { description = "Wi-Fi bağlantılarını düzenle" })
hl.bind(var_mainMod .. " + CTRL + B", hl.dsp.exec_cmd(launch .. "bluetooth"), { description = "Bluetooth yöneticisini aç" })
hl.bind(var_mainMod .. " + CTRL + P", hl.dsp.exec_cmd("~/.config/rofi/launcher.sh phone"), { description = "Telefon menüsünü aç (KDE Connect)" })
hl.bind(var_mainMod .. " + CTRL + ALT + C", hl.dsp.exec_cmd(launch .. "picker"), { description = "Renk seç ve panoya kopyala" })
hl.bind(var_mainMod .. " + N", hl.dsp.exec_cmd("hokum"), { description = "Bildirim panelini aç (Hokum)" })
hl.bind(var_mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("sh ~/.config/hypr/reload.sh"), { description = "Hyprland ayarlarını ve duvar kâğıdını yenile" })

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("bash ~/.config/hypr/hex-shortcuts.sh")
    -- hokum systemd user servisinden gelir, exec-once'a koyma (cift instance failed yapar)
    -- DMS: gecici systemd unit, cokerse Restart=on-failure kaldirir (paketli dms.service BusName yuzunden hokum'la cakisir)
    hl.exec_cmd("systemd-run --user --unit=dms-shell --collect -p Restart=on-failure -p RestartSec=2 -p Type=simple /usr/bin/dms run")
    hl.exec_cmd("/usr/libexec/polkit-kde-authentication-agent-1")
    hl.exec_cmd("kwalletd6") -- Helium cookie anahtari; acma isteminde parolayi gir
    hl.exec_cmd("kdeconnect-indicator")
    hl.exec_cmd("nm-applet --indicator &")
    hl.exec_cmd("wl-paste --watch cliphist store &")
end)

-- bind = , Print, exec, grim -g "$(slurp)" ~/Pictures/screenshot-$(date +%F-%H%M%S).png
hl.bind(var_mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"), { description = "Ekranı kilitle" })

hl.on("hyprland.start", function()
    hl.exec_cmd("hypridle")
    hl.exec_cmd("blueman-applet &")
end)

hl.bind("Print", hl.dsp.exec_cmd("sh ~/.config/hypr/screenshot.sh region"), { description = "Bölge seç ve ekran görüntüsünü düzenle" })
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("sh ~/.config/hypr/screenshot.sh region-clip"), { description = "Seçilen bölgeyi panoya kopyala" })
hl.bind(var_mainMod .. " + Print", hl.dsp.exec_cmd("sh ~/.config/hypr/screenshot.sh window"), { description = "Pencere görüntüsünü panoya kopyala" })
hl.bind(var_mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd("sh ~/.config/hypr/screenshot.sh full"), { description = "Tam ekran görüntüsünü kaydet" })

-- HyprMod managed settings
require("hyprland-gui")

-- DMS generates this file when cursor settings are configured.
if package.searchpath("dms.cursor", package.path) then
    require("dms.cursor")
end

-- Cursor manager is initialized separately from hl.env. Replay the saved
-- DMS choice after startup/reload; also sync app settings and activation env.
local function apply_saved_cursor()
    hl.exec_cmd("python3 ~/.config/hypr/apply-cursor.py")
end
hl.on("hyprland.start", apply_saved_cursor)
hl.on("config.reloaded", apply_saved_cursor)

-- ses/parlaklik OSD + medya + eksik tuslar (tek kopya)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("~/.config/hypr/vol-osd.sh mute"), {
    description = "Sesi kapat/aç",
    locked = true,
})
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("~/.config/hypr/vol-osd.sh down"), {
    description = "Sesi azalt",
    locked = true,
})
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("~/.config/hypr/vol-osd.sh up"), {
    description = "Sesi artır",
    locked = true,
})
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("~/.config/hypr/bri-osd.sh down"), {
    description = "Ekran parlaklığını azalt",
    locked = true,
})
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("~/.config/hypr/bri-osd.sh up"), {
    description = "Ekran parlaklığını artır",
    locked = true,
})
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), {
    description = "Medyayı oynat/duraklat",
    locked = true,
})
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), {
    description = "Sonraki parçaya geç",
    locked = true,
})
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), {
    description = "Önceki parçaya geç",
    locked = true,
})
hl.bind("XF86AudioStop", hl.dsp.exec_cmd("playerctl stop"), {
    description = "Medyayı durdur",
    locked = true,
})
-- Laptop Fn+F1..F12 (Fn OS'e modifier olarak gorunmez, cekirdek XF86 uretir)
-- sh ile cagirilir, +x biti gerekmez.
local fn = "sh ~/.config/hypr/fn-osd.sh "
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(fn .. "mic"), { locked = true, description = "Mikrofonu kapat/aç" })
hl.bind("XF86KbdBrightnessDown", hl.dsp.exec_cmd(fn .. "kbd-down"), { locked = true, description = "Klavye parlaklığını azalt" })
hl.bind("XF86KbdBrightnessUp", hl.dsp.exec_cmd(fn .. "kbd-up"), { locked = true, description = "Klavye parlaklığını artır" })
hl.bind("XF86KbdLightOnOff", hl.dsp.exec_cmd(fn .. "kbd-toggle"), { locked = true, description = "Klavye ışığını aç/kapat" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(fn .. "play"), { locked = true, description = "Medyayı oynat/duraklat" })
hl.bind("XF86AudioRewind", hl.dsp.exec_cmd(fn .. "prev"), { locked = true, description = "Önceki parçaya geç" })
hl.bind("XF86AudioForward", hl.dsp.exec_cmd(fn .. "next"), { locked = true, description = "Sonraki parçaya geç" })
hl.bind("XF86WLAN", hl.dsp.exec_cmd(fn .. "wifi"), { locked = true, description = "Wi-Fi bağlantısını aç/kapat" })
hl.bind("XF86RFKill", hl.dsp.exec_cmd(fn .. "airplane"), { locked = true, description = "Uçak modunu aç/kapat" })
hl.bind("XF86UWB", hl.dsp.exec_cmd(fn .. "airplane"), { locked = true, description = "Uçak modunu aç/kapat" })
hl.bind("XF86Bluetooth", hl.dsp.exec_cmd(fn .. "bluetooth"), { locked = true, description = "Bluetooth bağlantısını aç/kapat" })
hl.bind("XF86TouchpadToggle", hl.dsp.exec_cmd(fn .. "touchpad"), { locked = true, description = "Dokunmatik yüzeyi aç/kapat" })
hl.bind("XF86TouchpadOn", hl.dsp.exec_cmd(fn .. "touchpad-on"), { locked = true, description = "Dokunmatik yüzeyi aç" })
hl.bind("XF86TouchpadOff", hl.dsp.exec_cmd(fn .. "touchpad-off"), { locked = true, description = "Dokunmatik yüzeyi kapat" })
hl.bind("XF86Display", hl.dsp.exec_cmd(fn .. "display"), { locked = true, description = "Ekran çıkışını ayarla" })
hl.bind("XF86DisplayOff", hl.dsp.exec_cmd("hyprctl dispatch dpms off"), { locked = true, description = "Ekranları kapat" })
hl.bind("XF86WebCam", hl.dsp.exec_cmd(fn .. "webcam"), { locked = true, description = "Kamerayı aç" })
hl.bind("XF86Calculator", hl.dsp.exec_cmd(fn .. "calc"), { locked = true, description = "Hesap makinesini aç" })
hl.bind("XF86Explorer", hl.dsp.exec_cmd(fn .. "explorer"), { locked = true, description = "Dosya yöneticisini aç" })
hl.bind("XF86HomePage", hl.dsp.exec_cmd(fn .. "explorer"), { locked = true, description = "Dosya yöneticisini aç" })
hl.bind("XF86MyComputer", hl.dsp.exec_cmd(fn .. "explorer"), { locked = true, description = "Dosya yöneticisini aç" })
hl.bind("XF86WWW", hl.dsp.exec_cmd(fn .. "browser"), { locked = true, description = "Tarayıcıyı aç" })
hl.bind("XF86Mail", hl.dsp.exec_cmd(fn .. "mail"), { locked = true, description = "E-posta uygulamasını aç" })
hl.bind("XF86Search", hl.dsp.exec_cmd(fn .. "search"), { locked = true, description = "Uygulama başlatıcıyı aç" })
hl.bind("XF86ScreenSaver", hl.dsp.exec_cmd(fn .. "lock"), { locked = true, description = "Ekranı kilitle" })
hl.bind("XF86Sleep", hl.dsp.exec_cmd(fn .. "sleep"), { locked = true, description = "Bilgisayarı uykuya al" })
hl.bind("XF86Suspend", hl.dsp.exec_cmd(fn .. "sleep"), { locked = true, description = "Bilgisayarı uykuya al" })
hl.bind("XF86Hibernate", hl.dsp.exec_cmd(fn .. "hibernate"), { locked = true, description = "Bilgisayarı hazırda beklet" })
hl.bind("XF86PowerOff", hl.dsp.exec_cmd(fn .. "power"), { locked = true, description = "Güç menüsünü aç" })
hl.bind("XF86Battery", hl.dsp.exec_cmd(fn .. "battery"), { locked = true, description = "Pil durumunu göster" })

-- Bas-konus (Discord PTT fix): sol ALT basili = mic acik, birak = mic kapali.
-- Discord'u "Ses Etkinligi" moduna al, Discord ici PTT tusunu kaldir.
-- NOT: Alt_L keysym'i tek basina bind olmuyor, keycode 64 (sol ALT) kullanildi.
-- Tusu degistirmek icin code:64 yerine baska tus yaz (Caps_Lock, Control_R...).
local ptt_key = "code:64"
hl.bind(ptt_key, hl.dsp.exec_cmd(fn .. "ptt-on"), { description = "Bas-konuş: mikrofonu aç" })
if hl.bindr then
    hl.bindr(ptt_key, hl.dsp.exec_cmd(fn .. "ptt-off"), { description = "Bas-konuş: mikrofonu kapat" })
else
    -- HyprMod'un hl.bindr destegi yoksa hyprland.conf'taki su satirlari kullan:
    -- bind = , code:64, exec, sh ~/.config/hypr/fn-osd.sh ptt-on
    -- bindr = , code:64, exec, sh ~/.config/hypr/fn-osd.sh ptt-off
end
hl.on("hyprland.start", function()
    hl.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ 1")
end)
hl.bind("ALT + Q", hl.dsp.window.close(), { description = "Pencereyi kapat" })
hl.bind("ALT + Space", hl.dsp.exec_cmd("hex dictation toggle"), { description = "Hex dikteyi başlat/durdur" })
hl.bind(var_mainMod .. " + " .. "X", hl.dsp.exec_cmd("~/.config/rofi/launcher.sh power"), { description = "Güç menüsünü aç" })
hl.bind(var_mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("~/.config/rofi/launcher.sh clipboard"), { description = "Pano geçmişini aç" })

-- Pencere kurallari (hyprland.conf ile senkron)
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
for _, cls in ipairs({
    "^org\\.pulseaudio\\.pavucontrol$", "^blueman-manager$", "^nm-connection-editor$",
    "^gnome-calculator$", "^kcalc$", "^qalculate-gtk$", "^wdisplays$", "^guvcview$",
}) do
    hl.window_rule({
        name = "float-" .. cls,
        match = { class = cls },
        float = true,
        center = true,
    })
end
hl.window_rule({
    name = "portal-filepicker",
    match = { class = "^xdg-desktop-portal-gtk$", title = "^Open File.*$" },
    float = true,
    center = true,
})
hl.window_rule({
    name = "pip",
    match = { title = "^Picture-in-Picture$" },
    float = true,
    pin = true,
})

-- Screenshot-compatible launchers: managed floating Rofi, no exclusive layer grab.
hl.window_rule({
    name = "rofi-floating",
    match = { class = "^(Rofi|rofi)$" },
    float = true,
    center = true,
    border_size = 0,
    rounding = 16,
    opacity = "1.0 override 1.0 override",
    no_anim = true,
    no_blur = true,
})
-- Flameshot's capture must never enter the tiling layout or steal fullscreen.
-- Keep the client-requested size so capture geometry follows the selected screen.
hl.window_rule({
    name = "flameshot-floating",
    match = { class = "^(flameshot|org[.]flameshot[.]Flameshot)$" },
    float = true,
    center = true,
    fullscreen_state = "0 0",
    border_size = 0,
    rounding = 0,
    opacity = "1.0 override 1.0 override",
    no_anim = true,
    no_blur = true,
})
