cask "cyriltovena-leech" do
  version "0.1.5"
  sha256 "1e520a9d2744fd5443d0800bd446fcd3c3395e9d98b91ca86ad3267e13468234"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
