cask "bezelcut" do
  version "1.12.0"
  sha256 "82ef9f041d04d53fe0a9e1ef05bf5c89d86de5a00872266ea859ae0c299cf13c"

  url "https://bezelcut.com/releases/Bezelcut-#{version}.dmg"
  name "Bezelcut"
  desc "Studio-lit 3D device mockups and app demo videos"
  homepage "https://bezelcut.com/"

  livecheck do
    url "https://bezelcut.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma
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
