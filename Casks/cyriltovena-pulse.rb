cask "cyriltovena-pulse" do
  version "0.1.8"
  sha256 "770073a54482c924e9703f5cf052f16b544e1ab4e0040e7a51f71c782ecae79d"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
