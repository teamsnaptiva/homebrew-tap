cask "screenshotter" do
  version "1.2.0"
  sha256 "6a8fc68c8157a6e7a9692e044a6606fa012d752bac60d18ed7ee3ca9365c7d16"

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
