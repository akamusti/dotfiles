import json
from pathlib import Path
import runpy
import shutil
import subprocess
import tempfile
import tomllib
import unittest

PACKAGE = Path(__file__).resolve().parents[1]
ROOT = PACKAGE.parent
MODULE = runpy.run_path(str(PACKAGE / "theme-apply"))


class ThemeTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.target = Path(self.temp.name)
        for directory in ("foot", "hypr", "rofi", "DankMaterialShell", "hokum", "kitty"):
            shutil.copytree(ROOT / directory, self.target / directory)
        self.colors = tomllib.loads((PACKAGE / "palettes/mocha.toml").read_text())["colors"]

    def command(self, *args):
        return subprocess.run([str(PACKAGE / "theme-apply"), "--target", str(self.target), *args],
                              capture_output=True, text=True)

    def test_palette_changes_all_consumers_and_preserves_preferences(self):
        foot = self.target / "foot/foot.ini"
        foot.write_text(foot.read_text().replace("alpha=0.92", "alpha=0.73").replace("pad=8x8", "pad=12x12"))
        settings = self.target / "DankMaterialShell/settings.json"
        data = json.loads(settings.read_text())
        data["personalSetting"] = {"keep": True}
        settings.write_text(json.dumps(data))
        self.colors["accent"] = "#123456"
        self.colors["surface"] = "#234567"
        output = MODULE["render"](self.target, self.colors)
        for name in ("DankMaterialShell/themes/mocha.json", "hokum/themes/mocha.kdl",
                     "rofi/themes/colors.rasi", "kitty/theme.conf", "foot/foot.ini",
                     "hypr/hyprland.conf", "hypr/hyprland.lua"):
            self.assertIn("123456", output[name], name)
        self.assertIn("#234567", output["rofi/themes/golden-hour.rasi"])
        self.assertIn("alpha=0.73", output["foot/foot.ini"])
        self.assertIn("pad=12x12", output["foot/foot.ini"])
        self.assertEqual(json.loads(output["DankMaterialShell/settings.json"])["personalSetting"], {"keep": True})
        for name in ("hypr/hyprland.conf", "hypr/hyprland.lua"):
            before = (self.target / name).read_text().splitlines()
            after = output[name].splitlines()
            self.assertEqual(len(before), len(after))
            self.assertLessEqual(sum(a != b for a, b in zip(before, after)), 3)

    def test_dry_run_backup_and_repeat_application(self):
        settings = self.target / "DankMaterialShell/settings.json"
        original = settings.read_bytes()
        self.assertEqual(self.command("--dry-run").returncode, 0)
        self.assertEqual(settings.read_bytes(), original)
        self.assertFalse((self.target / "theme-sync/backups").exists())
        first = self.command()
        self.assertEqual(first.returncode, 0, first.stderr)
        backups = list((self.target / "theme-sync/backups").iterdir())
        self.assertEqual(len(backups), 1)
        self.assertEqual((backups[0] / "DankMaterialShell/settings.json").read_bytes(), original)
        second = self.command()
        self.assertEqual(second.returncode, 0, second.stderr)
        self.assertIn("0 dosya", second.stdout)
        self.assertEqual(list((self.target / "theme-sync/backups").iterdir()), backups)

    def test_invalid_config_prevents_all_writes(self):
        path = self.target / "hypr/hyprland.lua"
        path.write_text(path.read_text().replace("inactive_border", "missing_border"))
        files = {p: p.read_bytes() for p in self.target.rglob("*") if p.is_file()}
        result = self.command()
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual(files, {p: p.read_bytes() for p in self.target.rglob("*") if p.is_file()})


if __name__ == "__main__":
    unittest.main()
