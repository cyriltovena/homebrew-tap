cask "cyriltovena-bloodshot" do
  version "0.1.5"
  sha256 "354c95c47ff11d7f173f2d31627663b91d887348adf95f26ffe5945fae7fc693"

  url "https://github.com/cyriltovena/bloodshot/releases/download/v#{version}/bloodshot-#{version}-macos-universal.tar.gz"
  name "Bloodshot"
  desc "Screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodshot"

  depends_on macos: :sequoia

  app "bloodshot-#{version}-macos-universal/Bloodshot.app"
end
