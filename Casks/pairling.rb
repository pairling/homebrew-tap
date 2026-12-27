cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.68"
  sha256 arm:   "d6858fafe940f9473a833cfaa43160a21393a17fd9512c6f6d9a9caf3706808a",
         intel: "597790b7ae0a45e57dfae62c0d6b578fe652b302ec51c3391fb6f6ae954a9a31"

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
