class Pulse < Formula
  desc "Native macOS menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"
  url "https://github.com/cyriltovena/pulse/releases/download/v0.1.10/pulse-0.1.10-macos-universal.tar.gz"
  sha256 "ed8a8d8a58a2e2135ada559f84cc5dec13158d797f098eecd07d9fc4a29fe2d0"
  license "MIT"

  depends_on macos: :sequoia

  def install
    libexec.install "Pulse.app"
    doc.install "third-party"
    launcher = (tap.path/"scripts/launcher.sh").read
    (bin/"pulse").write launcher.sub("@APP@") { (opt_libexec/"Pulse.app").to_s.shellescape }
    (bin/"pulse").chmod 0755
  end

  def caveats
    <<~EOS
      Run pulse --link-app to add Pulse to ~/Applications.
      Run pulse --unlink-app before uninstalling the formula.
      This build is ad hoc signed and not notarized. macOS may require approval
      again after an upgrade.
    EOS
  end

  test do
    assert_equal "Pulse #{version}", shell_output("#{bin}/pulse --version").strip
    assert_match "CPU", shell_output("#{bin}/pulse --sample")
  end
end
