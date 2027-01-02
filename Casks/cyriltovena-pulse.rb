cask "cyriltovena-pulse" do
  version "0.1.13"
  sha256 "2680d6b9821fb7054e262d55145967b03948b3403fe5e45b20f4812f9e60eb95"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
