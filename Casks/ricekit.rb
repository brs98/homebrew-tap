cask "ricekit" do
  version "0.6.1"
  sha256 "6f64513061936befdd8e2521325b328e6d3086aedebd2212435b90f78c9fa53a"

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

  # com.ricekit.dock is not here: it sees that the app is gone, brings the Dock
  # of macOS back as it was, and ends. Ended before that, it could not. These
  # steps also run for an upgrade, where RiceKit's Dock has to stay on; it waits
  # a minute for the new app.
  uninstall launchctl: [
              "com.ricekit.daemon",
              "com.ricekit.shell",
              "com.ricekit.tiling",
            ],
            quit:      [
              "com.ricekit.app",
              "com.ricekit.widgets",
            ]

  # The command for Terminal, which RiceKit links when asked to.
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
