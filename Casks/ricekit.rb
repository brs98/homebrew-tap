cask "ricekit" do
  version "0.3.2"
  sha256 "2225a59fbe610fee6e85b1f3d97de513b802da1f9aba61cac839fd2bb93feef7"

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
