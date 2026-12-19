cask "bezelcut" do
  version "1.8.1"
  sha256 "59c8324d241f086106929e95f47fb64ee7e26d947c28bc89730c9a6ca696cf16"

  url "https://bezelcut.com/releases/Bezelcut-#{version}.dmg"
  name "Bezelcut"
  desc "Studio-lit 3D device mockups and app demo videos"
  homepage "https://bezelcut.com/"

  livecheck do
    url "https://bezelcut.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Bezelcut.app"
  binary "#{appdir}/Bezelcut.app/Contents/MacOS/bezelcut-mcp"

  zap trash: [
    "~/Library/Application Support/Orbito",
    "~/Library/Caches/com.sambulosenda.orbito",
    "~/Library/Preferences/com.sambulosenda.orbito.plist",
    "~/Library/Saved Application State/com.sambulosenda.orbito.savedState",
  ]
end
