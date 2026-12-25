class Leech < Formula
  desc "Native macOS disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"
  url "https://github.com/cyriltovena/leech/releases/download/v0.1.6/leech-0.1.6-macos-universal.tar.gz"
  sha256 "78e10a6cb67dc69ea8c3f128b52c1eb65b9ba0dcf9dc5c3f352137dad41bd2bd"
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
