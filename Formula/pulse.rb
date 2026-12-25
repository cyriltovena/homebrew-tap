class Pulse < Formula
  desc "Native macOS menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"
  url "https://github.com/cyriltovena/pulse/releases/download/v0.1.5/pulse-0.1.5-macos-universal.tar.gz"
  sha256 "d74265d3aa39b24297117cd918dd8001e6979587ec13b3cfb341415124720022"
  license "MIT"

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
