cask "cyriltovena-leech" do
  version "0.1.6"
  sha256 "dbade82c9ce58b69665547a7e7c6fc8b69d14b4ccc6b252aeb9827307c932212"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
