# Cyril Tovena’s Homebrew tap

## Install on Mac

Each formula installs a native app and its terminal command on macOS 15 or later, on Intel and Apple silicon. The second command adds a symbolic link to your Applications folder. Choose the apps you want.

**Switching from a cask?** Quit the old app and any menu bar helper first. [Remove the cask](#app-only-casks) or move a manual copy out of Applications. The link command refuses to overwrite an app or another link.

```sh
brew install cyriltovena/tap/bloodclip && bloodclip --link-app
brew install cyriltovena/tap/leech && leech --link-app
brew install cyriltovena/tap/pulse && pulse --link-app
```

Open an app from `~/Applications`, Raycast or Spotlight. Spotlight can take time to show a new app. For terminal use alone, omit the part after the package name.

- [BloodClip](https://github.com/cyriltovena/bloodclip) — Run `bloodclip` and press **⇧⌘2** to capture an area. Follow the Screen Recording guide on first capture.
- [Leech](https://github.com/cyriltovena/leech) — Run `leech "$HOME"` for your home folder or `leech /` for the whole Mac. The optional GitHub worktree check uses an authenticated `gh` CLI.
- [Pulse](https://github.com/cyriltovena/pulse) — Run `pulse --show` to see the monitor. The unqualified `pulse` cask installs another product.

Use the full package names. Review any Homebrew trust request. The launchers check the app signature and bundle identifier. These builds use ad hoc signatures without Apple notarization. macOS can block first launch or request permission again after an upgrade.

## Upgrade or remove a formula

Save your work and quit the app first. For Leech, quit the menu bar helper too. Run `brew update`, then upgrade the apps you use.

```sh
brew upgrade cyriltovena/tap/bloodclip
brew upgrade cyriltovena/tap/leech
brew upgrade cyriltovena/tap/pulse
```

**Upgrading from Bloodshot?** Follow the [BloodClip upgrade guide](https://github.com/cyriltovena/bloodclip#upgrade-from-bloodshot). Run `bloodclip --link-app` after the formula upgrade. It removes only the old link that points to this tap’s previous app path.

If you installed an earlier formula, run its `--link-app` command once after the upgrade. The link targets Homebrew’s stable `opt` path and follows later upgrades. Running the command again is safe.

To uninstall, turn off startup at login and quit. Remove the link **before** the formula. Homebrew does not manage files in your home Applications folder. Each command removes only the link to its own app.

```sh
bloodclip --unlink-app && brew uninstall cyriltovena/tap/bloodclip
leech --unlink-app && brew uninstall cyriltovena/tap/leech
pulse --unlink-app && brew uninstall cyriltovena/tap/pulse
```

## App-only casks

As an alternative, a cask installs the app in `/Applications` without a terminal command. Avoid installing both forms of the same app.

```sh
brew install --cask cyriltovena/tap/cyriltovena-bloodclip
brew install --cask cyriltovena/tap/cyriltovena-leech
brew install --cask cyriltovena/tap/cyriltovena-pulse
```

Use `brew upgrade --cask` with the same full name to upgrade. To switch to a formula, quit the app and uninstall its cask first.

```sh
brew uninstall --cask cyriltovena/tap/cyriltovena-bloodclip
brew uninstall --cask cyriltovena/tap/cyriltovena-leech
brew uninstall --cask cyriltovena/tap/cyriltovena-pulse
```

## Release updates

Publish a stable GitHub release tagged `vX.Y.Z` in the app repository. Attach `<app>-X.Y.Z-macos-universal.tar.gz` for BloodClip and Pulse or `leech-X.Y.Z-macos-universal-app.tar.gz` for Leech. The archive must contain the matching top-level directory with the complete app inside. Both packages for each app use the same archive. Keep the standalone Leech CLI and direct Sparkle ZIPs separate.

The **Update Homebrew releases** workflow checks the latest releases at minutes 13 and 43 of each hour. You can also run it from Actions on `main`. It checks the asset digest against GitHub, validates the signatures and both Mac architectures, and checks app versions before committing the new URLs and checksums. It skips missing assets, prereleases and older or equal versions. To replace a published build, use a new version.
