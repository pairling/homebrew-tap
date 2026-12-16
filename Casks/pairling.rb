cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.15"
  sha256 arm:   "ecc05bc8c117a5d4bf20acf08058e4db0368ba0e2c44266abb3075681e8814fc",
         intel: "9c515bad79b621f8be0c6964899cc4c148bf7539a0f01453b19673261d67e962"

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
