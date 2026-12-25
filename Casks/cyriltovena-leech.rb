cask "cyriltovena-leech" do
  version "0.1.9"
  sha256 "bda71db703b0bdfd9811b73552544a641f94c2759ab24eec9eade85b859eaa02"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
