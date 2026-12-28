cask "bezelcut" do
  version "1.11.0"
  sha256 "d448b9a9dc1a15081ddab5fa9a406cba3e3aef1e6931b3b2867e2699216e1bf8"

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
