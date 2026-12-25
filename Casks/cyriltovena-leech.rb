cask "cyriltovena-leech" do
  version "0.1.7"
  sha256 "7baed08485b28ef2cc713f43a5fb5e09053207958e3ef6365c69467dd1288b57"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
