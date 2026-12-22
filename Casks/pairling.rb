cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.28"
  sha256 arm:   "252a07b5a5d3ab4a9b67489acf6429ffb2b0fdc337b6aac9d1c3370911fcdd49",
         intel: "aad653319a4b35c7335920e9dfa7f3dcd22fc555a9bdb2e63e480b2f677c41da"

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
