cask "cyriltovena-pulse" do
  version "0.1.9"
  sha256 "24a2ccd22f34598e327804e201fd30207795b40df3b326804ecbbb0a4cc3e04a"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
