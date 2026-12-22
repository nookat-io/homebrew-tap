cask "nookat" do
  version "0.1.12"
  sha256 "c04e68bc5f2685061f7651854cbe4a862b770eaff2aafe7a6da38a0249b0904d"

  url "https://github.com/nookat-io/nookat/releases/download/v#{version}/Nookat_#{version}_universal.dmg"
  name "Nookat"
  desc "Lightweight container management app"
  homepage "https://nookat.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Nookat.app"

  uninstall quit: "io.nookat"

  zap launchctl: "Nookat",
      trash:     [
        "~/.nookat",
        "~/Library/Application Support/io.nookat",
        "~/Library/Caches/io.nookat",
        "~/Library/Preferences/io.nookat.plist",
        "~/Library/WebKit/io.nookat",
      ]

  caveats <<~EOS
    Nookat is not notarized by Apple yet, so macOS blocks its first launch.
    To allow it once, see:
      https://github.com/nookat-io/nookat#macos-first-launch
  EOS
end
