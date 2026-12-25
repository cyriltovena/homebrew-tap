cask "cyriltovena-bloodshot" do
  version "0.1.3"
  sha256 "f891590e63881689a52c4bc850f14bbf7856b39d4c977cffa7a084f002c3235f"

  url "https://github.com/cyriltovena/bloodshot/releases/download/v#{version}/bloodshot-#{version}-macos-universal.tar.gz"
  name "Bloodshot"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodshot"

  depends_on macos: :sequoia

  app "bloodshot-#{version}-macos-universal/Bloodshot.app"
end
