# Dash 的 Homebrew Tap

每个工具都有独立的安装配方，可以单独安装、升级和卸载。使用完整名称安装时，Homebrew 会自动添加这个 Tap。

## spcli

在 macOS 上使用 Spotify 桌面端内置的命令行工具。请先安装 Spotify 桌面端并登录。

```sh
brew install StreetCornelia/tap/spcli
spcli --help
spcli status --format json
```

[源码和使用说明](https://github.com/StreetCornelia/brew-tools/tree/main/spcli) · [Windows 下载](https://github.com/StreetCornelia/brew-tools/tree/main/spcli#windows)

## stand-up-wechat

微信站起来（微信账号中心）用于管理多个微信账号、浏览和导出本机聊天记录。适用于 Apple 芯片的 Mac，要求 macOS 14 或更高版本。请先安装官方微信。

如果 Homebrew 提示此 Cask 来自未受信任的 Tap，请先核对 [Cask 配方](Casks/stand-up-wechat.rb)，确认后执行 `brew trust --cask streetcornelia/tap/stand-up-wechat`，再重新安装。

```sh
brew install --cask StreetCornelia/tap/stand-up-wechat
open /Applications/StandUpWeChat.app
```

应用使用自签名证书，尚未通过 Apple 公证。macOS 可能会阻止首次打开。请先核对[发布页](https://github.com/StreetCornelia/homebrew-tap/releases?q=stand-up-wechat)的来源与 SHA-256。此 Tap 提供二进制安装包，源码保持私有。

```sh
brew upgrade --cask StreetCornelia/tap/stand-up-wechat
brew uninstall --cask stand-up-wechat
```

卸载只移除账号中心应用，保留账号数据、备份和导出文件。
