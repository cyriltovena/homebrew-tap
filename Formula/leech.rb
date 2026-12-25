class Leech < Formula
  desc "Native macOS disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"
  url "https://github.com/cyriltovena/leech/releases/download/v0.1.8/leech-0.1.8-macos-universal.tar.gz"
  sha256 "e24177bf9cb92225e1a678de47091d79b769690e3208ccb4d27e53338bca826f"
  license "MIT"

  depends_on macos: :sequoia

  def install
    bin.install "leech"
    doc.install "third-party"
  end

  test do
    (testpath/"package.json").write "{}"
    (testpath/"node_modules/example/index.js").write "export default 1;"
    assert_match "node_modules", shell_output("#{bin}/leech #{testpath} --time")
  end
end
