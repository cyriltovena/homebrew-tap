cask "cyriltovena-pulse" do
  version "0.1.6"
  sha256 "266531ff90349145b2b77fa000c3495228f45aa42deaedbdc507851e15f0b28a"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
