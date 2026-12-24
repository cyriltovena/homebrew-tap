class Pulse < Formula
  desc "Native macOS menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"
  url "https://github.com/cyriltovena/pulse/releases/download/v0.1.1/pulse-0.1.1-macos-arm64.tar.gz"
  version "0.1.1"
  sha256 "d3a427b6146052b3caba34497ae59fce3545af514f0259d5c60e6b5bf31bfa65"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    libexec.install "Pulse.app"
    doc.install "third-party"
    (bin/"pulse").write <<~SH
      #!/bin/sh
      set -eu
      app="#{opt_libexec}/Pulse.app"
      exe="$app/Contents/MacOS/Pulse"
      if [ -L "$app" ] || [ ! -x "$exe" ] ||
         ! /usr/bin/codesign --verify --strict -R='identifier "dev.cyriltovena.pulse"' "$app" 2>/dev/null; then
        echo "The Pulse bundle in the Homebrew prefix is missing or invalid." >&2
        exit 1
      fi
      case "$#" in
        0) exec /usr/bin/open "$app" ;;
        1)
          case "$1" in
            --version|--sample) exec "$exe" "$1" ;;
            --show|--pin) exec /usr/bin/open "$app" --args "$1" ;;
          esac
          ;;
      esac
      echo "Usage: pulse [--show | --pin | --sample | --version]" >&2
      exit 2
    SH
    (bin/"pulse").chmod 0755
  end

  test do
    assert_equal "Pulse #{version}", shell_output("#{bin}/pulse --version").strip
    assert_match "CPU", shell_output("#{bin}/pulse --sample")
  end
end
