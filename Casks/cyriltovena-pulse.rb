cask "cyriltovena-pulse" do
  version "0.1.5"
  sha256 "d74265d3aa39b24297117cd918dd8001e6979587ec13b3cfb341415124720022"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
