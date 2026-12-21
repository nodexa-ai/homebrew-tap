cask "nodexa-desktop" do
  version "1.0.6"
  sha256 "71339f08afbb1665ced6b8b51b3be69408d62b5df0874998677c89439a809803"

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
