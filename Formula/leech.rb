class Leech < Formula
  desc "Native macOS disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"
  url "https://github.com/cyriltovena/leech/releases/download/v0.1.10/leech-0.1.10-macos-universal-app.tar.gz"
  sha256 "a368621534d0978c8459618139263948e9e1bea088b3402d7bf62d5c4b8336f7"
  license "MIT"

  depends_on macos: :sequoia

  def install
    libexec.install "Leech.app"
    doc.install "third-party"
    launcher = (tap.path/"scripts/launcher.sh").read
    (bin/"leech").write launcher.sub("@APP@") { (opt_libexec/"Leech.app").to_s.shellescape }
    (bin/"leech").chmod 0755
  end

  def caveats
    <<~EOS
      Run leech --link-app to add Leech to ~/Applications.
      Run leech --unlink-app before uninstalling the formula.
      This build is ad hoc signed and not notarized. macOS may require approval
      again after an upgrade.
    EOS
  end

  test do
    (testpath/"package.json").write "{}"
    (testpath/"node_modules/example/index.js").write "export default 1;"
    assert_match "node_modules", shell_output("#{bin}/leech #{testpath} --time")
  end
end
