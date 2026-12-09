cask "nookat" do
  version "0.1.11"
  sha256 "a83d2224c8f7ee3a52a8252966b825269e29fce3bc374ff07a2a1dde2c774116"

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
