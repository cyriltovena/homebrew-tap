cask "cyriltovena-leech" do
  version "0.1.12"
  sha256 "8f23fba1df09abbabae2de9b8aad9b5098d6c9fceb48ded7eec1ecd068821d35"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
