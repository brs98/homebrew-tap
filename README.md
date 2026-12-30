# RiceKit for Homebrew

[RiceKit](https://ricekit.app) brings tiling, a bar, window borders and themes to your Mac.

```sh
brew install --cask brs98/tap/ricekit
```

RiceKit needs macOS 14 or newer. It updates itself. `brew upgrade` also updates it when the app on your Mac is older than the version here.

If the bar or window tiling is missing after a `brew upgrade` or `brew reinstall`, open RiceKit and turn it off and on again under **Desktop**.

Themes, wallpapers and app colors are free. The other parts work for 14 days and then need a [license](https://ricekit.app).

## Uninstall

First let RiceKit bring your desktop back to how it was. Turn off your Rice under **Rices**, then the Dock, the bar, window borders and window tiling under **Desktop**. After that:

```sh
brew uninstall --cask ricekit
```

`brew uninstall --zap --cask ricekit` also removes your settings, your own themes, the license on this Mac and the `ricekit` command for Terminal. To use the license on another Mac, choose **Remove…** next to Move to another Mac first, in RiceKit's **Settings**.

If you removed RiceKit while its Dock was on, the Dock of macOS can stay away, and RiceKit's own Dock is gone after you log out. These three lines bring the Dock of macOS back:

```sh
defaults delete com.apple.dock autohide-delay
defaults write com.apple.dock autohide -bool false
killall Dock
```
