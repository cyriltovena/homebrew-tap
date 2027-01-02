cask "cyriltovena-pulse" do
  version "0.1.12"
  sha256 "c34be344223ff22757858fb35c639a871875dbdc17aacb81eb8a8821d58282ac"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
