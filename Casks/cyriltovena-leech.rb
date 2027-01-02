cask "cyriltovena-leech" do
  version "0.1.14"
  sha256 "c24c4bcf39c5f23c73a4936baf79d32b9397e60fb659eb654ce864ecbab31934"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
