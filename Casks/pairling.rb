cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.16"
  sha256 arm:   "7656a7428d5cec37e380763f8871a05753cc842d4925c4c5f476fb1e3aaa5b15",
         intel: "dd23f051d800b21e2c0d9239214625190f20fb3385ef4ff133af3aef9313feb0"

  url "https://github.com/pairling/homebrew-tap/releases/download/v#{version}/Pairling-#{version}-#{arch}.dmg",
      verified: "github.com/pairling/homebrew-tap/"
  name "Pairling"
  desc "Private Mac companion for controlling local AI coding agents from iPhone and iPad"
  homepage "https://pairling.dev"

  livecheck do
    url "https://pairling.dev/appcast-arm64.xml"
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
  ]
end
