# RiceKit for Homebrew

[RiceKit](https://ricekit.app) brings tiling, a bar, window borders and themes to your Mac. It needs macOS 14 or newer.

```sh
brew install --cask brs98/tap/ricekit
```

RiceKit installs its updates by itself.

Themes, wallpapers and app colors are free. The other parts work for 14 days and then need a [license](https://ricekit.app).

## Uninstall

Turn your Rice off in RiceKit first, so that your desktop goes back to how it was. Then:

```sh
brew uninstall --cask ricekit
```

If RiceKit's Dock was still on, the Dock of macOS comes back about a minute later.

`brew uninstall --zap --cask ricekit` also removes your settings, your own themes, the license on this Mac and the `ricekit` command for Terminal. To use the license on another Mac, first choose **Remove…** next to **Move to another Mac** in RiceKit's Settings.
