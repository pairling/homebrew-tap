cask "pairling" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.21"
  sha256 arm:   "4ee1004f5d43ed0b89cace1da70f11fdb8cae792f802a7c964951ec2195daa6c",
         intel: "5a92a34c996858bd4cdb3f828e194ee836c8b1b33036be0a5f96358cfa102096"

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
