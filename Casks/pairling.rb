cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.24"
  sha256 arm:   "dc5e259ffba0a5e8682479f632f7e85d08fdab1704ec4225c8043ae038fbd874",
         intel: "5666e8270b97e1e6d7949a81feaa0b0c5f74565801bd26876944e377def01be3"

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

  zap trash: [
    "~/Library/Application Support/Pairling",
    "~/Library/Logs/Pairling",
    "~/Library/Preferences/dev.pairling.safety.plist",
    "~/.pairling/run",
  ]
end
