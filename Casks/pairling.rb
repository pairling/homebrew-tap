cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.29"
  sha256 arm:   "30fac5ee301ca8f800365811e084507676ad85bd5232708fd932fdd8968b1282",
         intel: "f9e76803704c8f21c0e7303cc633ea9ec9930c8ad0c60174f95030d3fa4ca9ff"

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
