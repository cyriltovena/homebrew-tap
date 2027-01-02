cask "cyriltovena-bloodclip" do
  version "0.1.11"
  sha256 "a1da6304ccbd3368df717148885e2e554cb98a7f5b1af4775560ebb7a92f9a28"

  url "https://github.com/cyriltovena/bloodclip/releases/download/v#{version}/bloodclip-#{version}-macos-universal.tar.gz"
  name "BloodClip"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodclip"

  depends_on macos: :sequoia

  app "bloodclip-#{version}-macos-universal/BloodClip.app"
end
