import hashlib
import plistlib
import tarfile
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
import json

import update


class Releases(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.addCleanup(os.chdir, Path.cwd())
        os.chdir(tmp.name)
        self.formula = Path("Formula/leech.rb")
        self.formula.parent.mkdir()
        self.original = ('  url "https://github.com/cyriltovena/leech/releases/download/v0.1.9/'
                         'leech-0.1.9-macos-universal-app.tar.gz"\n  sha256 "' + 'a' * 64 + '"\n')
        self.formula.write_text(self.original)
        self.cask = Path("Casks/cyriltovena-leech.rb")
        self.cask.parent.mkdir()
        self.cask.write_text('  version "0.1.9"\n  sha256 "' + 'a' * 64 + '"\n')

    def sync(self, tag, prerelease=False, assets=()):
        data = dict(tag_name=tag, prerelease=prerelease, draft=False, assets=assets)
        with patch("subprocess.check_output", return_value=json.dumps(data)):
            update.update("leech")

    def test_skip(self):
        with patch("subprocess.run") as download:
            for tag in ("v0.1.8", "v0.1.9", "nightly", "v0.1.10-rc1", "v0.1.10"):
                self.sync(tag)
            self.sync("v0.1.10", prerelease=True)
            download.assert_not_called()
        self.assertEqual(self.formula.read_text(), self.original)

    def test_verify_before_write(self):
        asset = dict(name="leech-0.1.10-macos-universal-app.tar.gz", state="uploaded", digest="sha256:" + "b" * 64)
        with patch("subprocess.run"), patch("update.verify", side_effect=ValueError):
            with self.assertRaises(ValueError):
                self.sync("v0.1.10", assets=[asset])
        self.assertEqual(self.formula.read_text(), self.original)
        with patch("subprocess.run"), patch("update.verify", return_value="b" * 64):
            self.sync("v0.1.10", assets=[asset])
        self.assertEqual(self.formula.read_text(), self.original.replace("0.1.9", "0.1.10").replace("a" * 64, "b" * 64))

    def test_late_app_asset(self):
        cli = dict(name="leech-0.1.10-macos-universal.tar.gz", state="uploaded", digest="sha256:" + "b" * 64)
        with patch("subprocess.run") as download:
            self.sync("v0.1.10", assets=[cli])
            download.assert_not_called()
        self.assertIn("0.1.9", self.cask.read_text())
        self.assertEqual(self.formula.read_text(), self.original)

        app = dict(name="leech-0.1.10-macos-universal-app.tar.gz", state="uploaded", digest="sha256:" + "c" * 64)
        with patch("subprocess.run"), patch("update.verify", return_value="c" * 64) as verify:
            self.sync("v0.1.10", assets=[cli, app])
            verify.assert_called_once()
            self.assertEqual(verify.call_args.args[2].name, app["name"])
        self.assertIn('version "0.1.10"', self.cask.read_text())
        self.assertIn("c" * 64, self.cask.read_text())
        self.assertIn("c" * 64, self.formula.read_text())
        self.assertIn(app["name"], self.formula.read_text())

    def test_bloodclip_keeps_the_original_bundle_id(self):
        archive = Path("bloodclip-0.1.9-macos-universal.tar.gz")
        plist = Path("Info.plist")
        for identifier in ("dev.cyriltovena.bloodshot", "dev.cyriltovena.bloodclip"):
            plist.write_bytes(plistlib.dumps(dict(CFBundleIdentifier=identifier, CFBundleExecutable="BloodClip",
                                                  CFBundleShortVersionString="0.1.9")))
            with tarfile.open(archive, "w:gz") as bundle:
                bundle.add(plist, "bloodclip-0.1.9-macos-universal/BloodClip.app/Contents/Info.plist")
            digest = "sha256:" + hashlib.sha256(archive.read_bytes()).hexdigest()
            with patch("subprocess.check_output", return_value=""), patch("subprocess.run") as run:
                if identifier == "dev.cyriltovena.bloodshot":
                    self.assertEqual(update.verify("bloodclip", "0.1.9", archive, digest), digest[7:])
                    run.assert_any_call(["lipo", Path("bloodclip-0.1.9-macos-universal/BloodClip.app/Contents/MacOS/BloodClip"),
                                         "-verify_arch", "arm64"], check=True)
                else:
                    with self.assertRaisesRegex(ValueError, "unexpected app identity"):
                        update.verify("bloodclip", "0.1.9", archive, digest)
                    run.assert_not_called()
