cask "ricekit" do
  version "0.4.1"
  sha256 "c255d06d9997b379386ac71e4d07af237b7e866ad1dac3e91e13f58e9b615756"

  url "https://github.com/brs98/ricekit-releases/releases/download/v#{version}/RiceKit_#{version}_universal.dmg"
  name "RiceKit"
  desc "Tiling, a bar, window borders and themes for the whole desktop"
  homepage "https://ricekit.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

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
