cask "cyriltovena-bloodshot" do
  version "0.1.7"
  sha256 "b865714f59011100af6e8b0267e2aa551dcc42fe809d5dc89ad6651c00cbdf4f"

  url "https://github.com/cyriltovena/bloodshot/releases/download/v#{version}/bloodshot-#{version}-macos-universal.tar.gz"
  name "Bloodshot"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodshot"

  depends_on macos: :sequoia

  app "bloodshot-#{version}-macos-universal/Bloodshot.app"
end
