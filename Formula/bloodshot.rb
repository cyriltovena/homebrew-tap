class Bloodshot < Formula
  desc "Native macOS screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodshot"
  url "https://github.com/cyriltovena/bloodshot/releases/download/v0.1.0/bloodshot-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "157665d06f45e52ebb839d8d94544d15afcfcf471a0e2866c8993921d55690c4"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  # Relocating the embedded library would invalidate the app signature.
  preserve_rpath

  def install
    libexec.install "Bloodshot.app"
    (bin/"bloodshot").write <<~SH
      #!/bin/sh
      set -eu
      app="#{opt_libexec}/Bloodshot.app"
      if [ -L "$app" ] || ! /usr/bin/codesign --verify --deep --strict -R='identifier "dev.cyriltovena.bloodshot"' "$app" 2>/dev/null; then
        echo "The Bloodshot app in the Homebrew prefix is missing or invalid." >&2
        exit 1
      fi
      case "$#" in
        0) exec /usr/bin/open "$app" ;;
        1) if [ "$1" = "--version" ]; then exec "$app/Contents/MacOS/Bloodshot" --version; fi ;;
      esac
      echo "Usage: bloodshot [--version]" >&2
      exit 2
    SH
    (bin/"bloodshot").chmod 0755
  end

  def caveats
    <<~EOS
      Run bloodshot to open the editor. To grant Screen Recording access, add
      #{opt_libexec}/Bloodshot.app
      in System Settings > Privacy & Security > Screen & System Audio Recording.

      This build is ad hoc signed and not notarized. macOS may require approval
      again after an upgrade.
    EOS
  end

  test do
    app = libexec/"Bloodshot.app"
    assert_path_exists app/"Contents/Frameworks/libBloodshot.dylib"
    assert_path_exists app/"Contents/Resources/Flow.metal"
    assert_path_exists app/"Contents/Resources/Bloodshot.icns"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
    assert_equal "Bloodshot #{version}", shell_output("#{bin}/bloodshot --version").strip
  end
end
