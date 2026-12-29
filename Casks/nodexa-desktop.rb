cask "nodexa-desktop" do
  version "1.0.7"
  sha256 "8b9e9444a02871f9f32e066637c59a679e183f84fbb247e8a9e1fb94fca8c538"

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
