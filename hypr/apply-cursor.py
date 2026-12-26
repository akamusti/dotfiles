#!/usr/bin/env python3
"""Replay DMS's saved cursor on session startup and config reload, without UWSM."""
import configparser
import json
import os
from pathlib import Path
import re
import shutil
import subprocess


def run(*args, env=None):
    return subprocess.run(args, env=env, check=True, capture_output=True, text=True, timeout=10)


def main():
    config = Path(os.environ.get("XDG_CONFIG_HOME", Path.home() / ".config"))
    settings = json.loads((config / "DankMaterialShell/settings.json").read_text())
    cursor = settings.get("cursorSettings", {})
    theme = cursor.get("theme")
    if not theme or theme == "System Default":
        theme = run("gsettings", "get", "org.gnome.desktop.interface", "cursor-theme").stdout.strip().strip("'")
    size = int(cursor.get("size") or 24)
    if not theme or any(c in theme for c in '\n\r\x00') or not 1 <= size <= 512:
        raise ValueError("Invalid DMS cursor theme or size")
    env = os.environ.copy()
    values = {"XCURSOR_THEME": theme, "HYPRCURSOR_THEME": theme,
              "XCURSOR_SIZE": str(size), "HYPRCURSOR_SIZE": str(size)}
    env.update(values)
    # Update compositor children, then explicitly refresh its cursor manager.
    lua = "; ".join(f"hl.env({json.dumps(k)}, {json.dumps(v, ensure_ascii=False)})" for k, v in values.items())
    run("hyprctl", "eval", lua)
    run("hyprctl", "setcursor", theme, str(size))
    # GTK ini files can override GSettings, including in newly started apps.
    for version in ("gtk-3.0", "gtk-4.0"):
        path = config / version / "settings.ini"
        ini = configparser.ConfigParser(interpolation=None, strict=False)
        ini.read(path)
        if not ini.has_section("Settings"):
            ini.add_section("Settings")
        ini.set("Settings", "gtk-cursor-theme-name", theme)
        ini.set("Settings", "gtk-cursor-theme-size", str(size))
        if path.exists():
            old = configparser.ConfigParser(interpolation=None, strict=False)
            old.read(path)
            if old == ini:
                continue
        path.parent.mkdir(parents=True, exist_ok=True)
        with path.open("w") as stream:
            ini.write(stream, space_around_delimiters=False)
    run("gsettings", "set", "org.gnome.desktop.interface", "cursor-theme", theme)
    run("gsettings", "set", "org.gnome.desktop.interface", "cursor-size", str(size))
    # XWayland apps read Xresources; keep unrelated resources intact.
    path = Path.home() / ".Xresources"
    text = path.read_text() if path.exists() else ""
    text = re.sub(r"(?m)^\s*Xcursor\.(?:theme|size):[^\n]*\n?", "", text)
    text = text.rstrip("\n") + ("\n" if text.strip() else "")
    text += f"Xcursor.theme: {theme}\nXcursor.size: {size}\n"
    if not path.exists() or path.read_text() != text:
        path.write_text(text)
    if shutil.which("xrdb") and os.environ.get("DISPLAY"):
        run("xrdb", "-merge", str(path))
    run("dbus-update-activation-environment", "--systemd", *values, env=env)
    print(f"DMS cursor applied: {theme} / {size}")


if __name__ == "__main__":
    main()
