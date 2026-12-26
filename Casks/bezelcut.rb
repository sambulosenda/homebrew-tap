cask "bezelcut" do
  version "1.10.5"
  sha256 "8f2af1ef1866f5ae6b7f17217ff45e1a88c6bc01dd3c8709eea283fe91777e6c"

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
