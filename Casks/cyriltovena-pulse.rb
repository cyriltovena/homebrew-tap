cask "cyriltovena-pulse" do
  version "0.1.10"
  sha256 "ed8a8d8a58a2e2135ada559f84cc5dec13158d797f098eecd07d9fc4a29fe2d0"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
