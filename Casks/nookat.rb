cask "nookat" do
  version "0.1.9"
  sha256 "af0605ea61db580d5d41cff39745bbc6bdbe906678f1f31ccf188001161e139e"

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
