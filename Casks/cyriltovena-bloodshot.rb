cask "cyriltovena-bloodshot" do
  version "0.1.2"
  sha256 "5a0a0a29a1222b06ba02cb4a84158d2d8c1cf88ab10190d5a7990cadba5b4f29"

  url "https://github.com/cyriltovena/bloodshot/releases/download/v#{version}/bloodshot-#{version}-macos-universal.tar.gz"
  name "Bloodshot"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodshot"

  depends_on macos: :sequoia

  app "bloodshot-#{version}-macos-universal/Bloodshot.app"
end
