cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.23"
  sha256 arm:   "7754718e2a863a3a030757cb7ce0dc863b302ad7f255d3fefa5e75c77766abfe",
         intel: "efc931d1ae962cc552b6c225d98ec2caca3c5c42e7463c7a121f412e5725b226"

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
