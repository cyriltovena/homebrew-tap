cask "cyriltovena-leech" do
  version "0.1.11"
  sha256 "25ce78cffc93a76b53319ad21fcf60950aa94858bafb35fbbdb690011015bac7"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
