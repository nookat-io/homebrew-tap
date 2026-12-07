cask "nookat" do
  version "0.1.10"
  sha256 "4ec8aa3e08800f47752f01f1ee362a5e2957f7f987ad2d0749f709cbc90e0894"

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
