class Pulse < Formula
  desc "Native macOS menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"
  url "https://github.com/cyriltovena/pulse/releases/download/v0.1.8/pulse-0.1.8-macos-universal.tar.gz"
  sha256 "770073a54482c924e9703f5cf052f16b544e1ab4e0040e7a51f71c782ecae79d"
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
