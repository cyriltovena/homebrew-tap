cask "cyriltovena-leech" do
  version "0.1.8"
  sha256 "bbf47065a9e9cf7afabaa69823679897ac43ddc9be2bf87183094aeb91716703"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
