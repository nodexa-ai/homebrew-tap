cask "nodexa-desktop" do
  version "1.0.5"
  sha256 "8b46820c90e63d69a91e24561612c03aa05f23f38dfc590153311b61e9a735d4"

  url "https://downloads.nodexa.cloud/desktop/nodexa-desktop-#{version}-arm64.dmg"
  name "Nodexa Desktop"
  desc "Run your coding agents with your company's context"
  homepage "https://nodexa.com.br/desktop"

  livecheck do
    url "https://downloads.nodexa.cloud/desktop/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Nodexa.app"

  zap trash: [
    "~/Library/Application Support/nodexa-desktop",
    "~/Library/Caches/ai.nodexa.app*",
    "~/Library/Logs/nodexa-desktop",
    "~/Library/Preferences/ai.nodexa.app.plist",
    "~/Library/Saved Application State/ai.nodexa.app.savedState",
  ]
end
