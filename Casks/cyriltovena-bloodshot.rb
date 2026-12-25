cask "cyriltovena-bloodshot" do
  version "0.1.6"
  sha256 "1f3a3ddad73e227f908a19ac3639447b286dd982a2d9604d44809f0f0f144a59"

  url "https://github.com/cyriltovena/bloodshot/releases/download/v#{version}/bloodshot-#{version}-macos-universal.tar.gz"
  name "Bloodshot"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodshot"

  depends_on macos: :sequoia

  app "bloodshot-#{version}-macos-universal/Bloodshot.app"
end
