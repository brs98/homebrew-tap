cask "ricekit" do
  version "0.3.1"
  sha256 "4d77a5344218119e6bb678810f843838a2cb6bd6cc68eff9f2b6c48a86684b4a"

  url "https://github.com/brs98/ricekit-releases/releases/download/v#{version}/RiceKit_#{version}_universal.dmg"
  name "RiceKit"
  desc "Tiling, a bar, window borders and themes for the whole desktop"
  homepage "https://ricekit.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "RiceKit.app"

  uninstall launchctl: [
              "com.ricekit.daemon",
              "com.ricekit.shell",
              "com.ricekit.tiling",
            ],
            quit:      [
              "com.ricekit.app",
              "com.ricekit.widgets",
            ]

  zap trash: [
    "~/.config/ricekit",
    "~/Library/Caches/com.ricekit.app",
    "~/Library/Preferences/com.ricekit.app.plist",
    "~/Library/Preferences/com.ricekit.widgets.plist",
    "~/Library/Saved Application State/com.ricekit.widgets.savedState",
    "~/Library/WebKit/com.ricekit.app",
  ]
end
