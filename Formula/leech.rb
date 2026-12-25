class Leech < Formula
  desc "Native macOS disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"
  url "https://github.com/cyriltovena/leech/releases/download/v0.1.4/leech-0.1.4-macos-arm64.tar.gz"
  sha256 "197acc6e7b4e984307652594e153d8406b1305eeda89ee2ded55bd3254f2bd33"
  license "MIT"

  depends_on arch: :arm64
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
