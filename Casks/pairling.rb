cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.86"
  sha256 arm:   "5962c22643cc47f160749c0f87b4b14ad7e661f5b484b60a4d6abbfb4d37b3c1",
         intel: "cff131dec3071a0b00c100b8ba88889305858c669e93d23bf9eb8991dc0a5229"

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
