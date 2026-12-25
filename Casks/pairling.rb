cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.41"
  sha256 arm:   "3e94b344c4414e993ada9a9e111c6c5a88eb692e0a2bbda60600d853a65c0dcb",
         intel: "eb19fd9d6769a17ff34b6cb14442791b2ae8532d7b9de74d5834572dcdd10874"

  url "https://github.com/pairling/homebrew-tap/releases/download/v#{version}/Pairling-#{version}-#{arch}.dmg",
      verified: "github.com/pairling/homebrew-tap/"
  name "Pairling"
  desc "Private Mac companion for controlling local AI coding agents from iPhone and iPad"
  homepage "https://pairling.dev"

  livecheck do
    url "https://pairling.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Pairling.app"
  binary "#{appdir}/Pairling.app/Contents/Resources/runtime/bin/pairling"

  uninstall quit:       "dev.pairling.safety",
            signal:     [
              ["TERM", "dev.pairling.safety"],
              ["TERM", "dev.pairling.automation"],
            ],
            on_upgrade: :signal

  zap launchctl: [
        "dev.pairling.automation",
        "dev.pairling.companiond",
        "dev.pairling.connectd",
        "dev.pairling.ptybroker",
      ],
      trash:     [
        "~/Library/Application Support/Pairling",
        "~/Library/Caches/dev.pairling.safety",
        "~/Library/Logs/Pairling",
        "~/Library/Preferences/dev.pairling.safety.plist",
        "~/.pairling/run",
      ]
end
