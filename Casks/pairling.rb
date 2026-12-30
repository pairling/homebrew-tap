cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.80"
  sha256 arm:   "577a011b35a6cd4c9406ff59633faa7ad3b51241629ce508ee061bdf4455b6c9",
         intel: "d843d28af13cbcac66dc9f238c6942ee0b7410b97c3bcd688b514eac6e31a907"

  url "https://github.com/pairling/homebrew-tap/releases/download/v#{version}/Pairling-#{version}-#{arch}.dmg"
  name "Pairling"
  desc "Private Mac companion for controlling local AI coding agents from iPhone and iPad"
  homepage "https://pairling.dev"

  livecheck do
    url "https://pairling.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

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
