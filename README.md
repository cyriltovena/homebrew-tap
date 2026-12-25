# Cyril Tovena’s Homebrew tap

Install [Leech](https://github.com/cyriltovena/leech) on an Intel or Apple silicon Mac with macOS 15 or later.

```sh
brew install cyriltovena/tap/leech
leech "$HOME"
```

Use `leech /` for the whole Mac. The optional GitHub worktree check uses an authenticated `gh` CLI.

To update, run `brew update` and then `brew upgrade cyriltovena/tap/leech`. To remove Leech, run `brew uninstall cyriltovena/tap/leech`.

## Pulse

Install [Pulse](https://github.com/cyriltovena/pulse), a native menu bar monitor for Intel and Apple silicon Macs with macOS 15 or later.

```sh
brew install cyriltovena/tap/pulse
pulse
```

Use the full formula name. The `pulse` cask installs a different app. This formula stores its bundle in its own prefix and verifies the bundle before launch. It leaves `/Applications/Pulse.app` alone.

To update, quit Pulse and run `brew update` followed by `brew upgrade cyriltovena/tap/pulse`. To remove it, turn off **Open at Login**, quit Pulse and run `brew uninstall cyriltovena/tap/pulse`.

## Bloodshot

Install [Bloodshot](https://github.com/cyriltovena/bloodshot), a native screenshot editor for Intel and Apple silicon Macs with macOS 15 or later.

```sh
brew install cyriltovena/tap/bloodshot
bloodshot
```

Press **⇧⌘2** to capture an area. Follow the Screen Recording guide on first capture. The launcher checks the complete app bundle before it opens. The release uses an ad hoc signature and has no Apple notarization.

To update, quit Bloodshot and run `brew update` followed by `brew upgrade cyriltovena/tap/bloodshot`. To remove it, turn off **Open at Login**, quit Bloodshot and run `brew uninstall cyriltovena/tap/bloodshot`.

## Release updates

Publish a stable GitHub release tagged `vX.Y.Z` in the app repository. Attach `<app>-X.Y.Z-macos-universal.tar.gz` with the same top-level directory name minus the extension. Keep the existing app or command layout.

The **Update Homebrew releases** workflow checks the latest releases at minutes 13 and 43 of each hour. You can also run it from Actions on `main`. It checks the asset digest against GitHub, validates the signatures and both Mac architectures, and checks app versions before committing the new URLs and checksums. It skips missing assets, prereleases and older or equal versions. To replace a published build, use a new version.
