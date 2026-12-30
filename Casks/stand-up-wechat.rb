cask "stand-up-wechat" do
  version "0.1.0"
  sha256 "ca7583d8340f5fea8230606d078c0b43d3eb27f6e3bf2263580cfa58340a88e6"

  url "https://github.com/StreetCornelia/homebrew-tap/releases/download/stand-up-wechat-v#{version}/StandUpWeChat-#{version}-arm64.zip"
  name "StandUpWeChat"
  name "微信站起来"
  desc "Manage WeChat accounts and browse local chat history"
  homepage "https://github.com/StreetCornelia/homebrew-tap#stand-up-wechat"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "StandUpWeChat.app"

  uninstall quit: "com.standupwechat.manager"
end
