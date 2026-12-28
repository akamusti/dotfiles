#!/usr/bin/env python3
"""Rofi script mode: preserve cliphist IDs; never execute clipboard text."""
import os
import subprocess
import sys


def header(key, value):
    print(f"\0{key}\x1f{value}")


def list_entries(message=None):
    header("prompt", "Pano")
    header("no-custom", "true")
    if message:
        header("message", message)
    result = subprocess.run(["cliphist", "list"], capture_output=True, check=True)
    for line in result.stdout.decode("utf-8", errors="replace").splitlines():
        entry_id, separator, preview = line.partition("\t")
        if not separator or not entry_id.isdecimal():
            continue
        # Metadata separators in copied content must not become Rofi row options.
        preview = preview.replace("\x00", " ").replace("\x1f", " ")
        print(f"{preview}\0info\x1f{entry_id}")


def main():
    action = os.environ.get("ROFI_RETV", "0")
    entry_id = os.environ.get("ROFI_INFO", "")
    if action not in ("1", "3") or not entry_id.isdecimal():
        list_entries()
        return
    if action == "3":
        subprocess.run(["cliphist", "delete"], input=entry_id.encode(), check=True)
        list_entries("Seçili kayıt silindi.")
        return
    decoded = subprocess.run(
        ["cliphist", "decode"], input=entry_id.encode(), capture_output=True, check=True
    )
    subprocess.run(["wl-copy"], input=decoded.stdout, check=True)


if __name__ == "__main__":
    try:
        main()
    except (OSError, subprocess.CalledProcessError):
        header("message", "Pano okunamadı. cliphist ve wl-clipboard kurulumunu kontrol et.")
        header("no-custom", "true")
        sys.exit(0)
