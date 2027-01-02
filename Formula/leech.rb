class Leech < Formula
  desc "Native macOS disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"
  url "https://github.com/cyriltovena/leech/releases/download/v0.1.14/leech-0.1.14-macos-universal-app.tar.gz"
  sha256 "c24c4bcf39c5f23c73a4936baf79d32b9397e60fb659eb654ce864ecbab31934"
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
