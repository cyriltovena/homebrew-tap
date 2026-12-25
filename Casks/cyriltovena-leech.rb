cask "cyriltovena-leech" do
  version "0.1.10"
  sha256 "a368621534d0978c8459618139263948e9e1bea088b3402d7bf62d5c4b8336f7"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
