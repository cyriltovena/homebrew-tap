cask "cyriltovena-bloodshot" do
  version "0.1.8"
  sha256 "a744eebb779060e5e71dc3e350456bf003228188a76bd5509ad32f8fe22529ed"

  url "https://github.com/cyriltovena/bloodshot/releases/download/v#{version}/bloodshot-#{version}-macos-universal.tar.gz"
  name "Bloodshot"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodshot"

  depends_on macos: :sequoia

  app "bloodshot-#{version}-macos-universal/Bloodshot.app"
end
