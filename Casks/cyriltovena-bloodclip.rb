cask "cyriltovena-bloodclip" do
  version "0.1.9"
  sha256 "1289fb91e935add70ad825688b8c02501110b7e77d56f37e8048ab3e47dc8f77"

  url "https://github.com/cyriltovena/bloodclip/releases/download/v#{version}/bloodclip-#{version}-macos-universal.tar.gz"
  name "BloodClip"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodclip"

  depends_on macos: :sequoia

  app "bloodclip-#{version}-macos-universal/BloodClip.app"
end
