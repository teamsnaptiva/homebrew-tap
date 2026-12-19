cask "screenshotter" do
  version "1.1.0"
  sha256 "4749c89682d6e41b3cd50c93281cc107343669233f9e5c38967d4933206f18f0"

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
