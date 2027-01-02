cask "cyriltovena-bloodclip" do
  version "0.1.10"
  sha256 "4246164de2c72dcc56e11debe22d8b195ad04713af4dc9c425086c51efc282e5"

  url "https://github.com/cyriltovena/bloodclip/releases/download/v#{version}/bloodclip-#{version}-macos-universal.tar.gz"
  name "BloodClip"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodclip"

  depends_on macos: :sequoia

  app "bloodclip-#{version}-macos-universal/BloodClip.app"
end
