cask "cyriltovena-leech" do
  version "0.1.13"
  sha256 "03c7bb8d490640b69070995741ed2b995aacae5ad4bdb7f8076bba7653ef60c0"

  url "https://github.com/cyriltovena/leech/releases/download/v#{version}/leech-#{version}-macos-universal-app.tar.gz"
  name "Leech"
  desc "Disk explorer with a live map and bulk cleanup"
  homepage "https://github.com/cyriltovena/leech"

  depends_on macos: :sequoia

  app "leech-#{version}-macos-universal-app/Leech.app"
end
