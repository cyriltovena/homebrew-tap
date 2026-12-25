cask "cyriltovena-pulse" do
  version "0.1.7"
  sha256 "63df43954a3b246890d77f7d5e32eb219a7daea54767e99946162413706047bc"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
