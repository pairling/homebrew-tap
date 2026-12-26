cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.63"
  sha256 arm:   "714ffce6b9ce084f4505826423fa05cbbce28769d799f75dddc1ba1b3ce47d65",
         intel: "a3aa33bcb04870eaf3b95015c544d442735e2f831f96b6591434034e82d792f8"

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
