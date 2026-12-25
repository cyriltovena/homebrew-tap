cask "cyriltovena-bloodshot" do
  version "0.1.4"
  sha256 "dfc993bdd41bbd8a26f47af8df5f01d3dc81d16c4ef3555245ef166c2cfc9740"

  url "https://github.com/cyriltovena/bloodshot/releases/download/v#{version}/bloodshot-#{version}-macos-universal.tar.gz"
  name "Bloodshot"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodshot"

  depends_on macos: :sequoia

  app "bloodshot-#{version}-macos-universal/Bloodshot.app"
end
