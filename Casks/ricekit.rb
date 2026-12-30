cask "ricekit" do
  version "0.5.1"
  sha256 "2e8eab3b800a240890850065643912a2d797589b0ebbc32cc79f5c0af4dbe5b5"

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

  # com.ricekit.dock is not here: these steps also run for an upgrade and a
  # reinstall, and while RiceKit's Dock is on the Dock of macOS is put away.
  # Ending it would leave the Mac without a Dock.
  uninstall launchctl: [
              "com.ricekit.daemon",
              "com.ricekit.shell",
              "com.ricekit.tiling",
            ],
            quit:      [
              "com.ricekit.app",
              "com.ricekit.widgets",
            ]

  zap delete: "/usr/local/bin/ricekit",
      trash:  [
        "~/.config/ricekit",
        "~/Library/Caches/com.ricekit.app",
        "~/Library/LaunchAgents/RiceKit.plist",
        "~/Library/Preferences/com.ricekit.app.plist",
        "~/Library/Preferences/com.ricekit.dock.plist",
        "~/Library/Preferences/com.ricekit.widgets.plist",
        "~/Library/Saved Application State/com.ricekit.widgets.savedState",
        "~/Library/WebKit/com.ricekit.app",
      ]
end
