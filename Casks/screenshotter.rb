cask "screenshotter" do
  version "1.0.3"
  sha256 "6df5ea47964ac9a5ff26c3be69f730210b3cf9286f09a7be0df288055fd73238"

  url "https://github.com/teamsnaptiva/screenshotter/releases/download/v#{version}/Screenshotter-#{version}.dmg"
  name "Screenshotter"
  desc "Fast, private screenshots with powerful annotations"
  homepage "https://github.com/teamsnaptiva/screenshotter"

  livecheck do
    url "https://teamsnaptiva.github.io/screenshotter/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Screenshotter.app"

  uninstall quit: "dev.screenshotter.Screenshotter"

  zap trash: [
    "~/Library/Application Support/Screenshotter",
    "~/Library/Caches/dev.screenshotter.Screenshotter",
    "~/Library/HTTPStorages/dev.screenshotter.Screenshotter",
    "~/Library/Preferences/dev.screenshotter.Screenshotter.plist",
    "~/Library/Saved Application State/dev.screenshotter.Screenshotter.savedState",
  ]
end
