cask "cyriltovena-pulse" do
  version "0.1.11"
  sha256 "8df1b62acc8cb82d6d5a56693d777effe960b4278edcd12d610e2ed7f3726b4b"

  url "https://github.com/cyriltovena/pulse/releases/download/v#{version}/pulse-#{version}-macos-universal.tar.gz"
  name "Pulse"
  desc "Menu bar monitor with per-process resource history"
  homepage "https://github.com/cyriltovena/pulse"

  depends_on macos: :sequoia

  app "pulse-#{version}-macos-universal/Pulse.app"
end
