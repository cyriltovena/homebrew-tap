cask "cyriltovena-pulse" do
  version "0.1.4"
  sha256 "356f9c2e01a05c5f3d8d7fc7e10c97209c2fc0f54ef9df8b8fe41ae8da3305ad"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
