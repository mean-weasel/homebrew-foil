cask "foil" do
  version "1.19.1"
  sha256 "7bb2c3f5f523bf51faff29c10ce136c52e2733f7247f26f68bc422b26c0dffab"

  url "https://github.com/usefoil/foil/releases/download/v1.19.1/Foil-1.19.1-macos.dmg"
  name "Foil"
  desc "Menu bar speech-to-text transcription with cloud and local providers"
  homepage "https://github.com/usefoil/foil"

  auto_updates true
  depends_on macos: :sonoma

  app "Foil.app"

  zap trash: [
    "~/Library/Application Support/com.neonwatty.Foil",
    "~/Library/Preferences/com.neonwatty.Foil.plist",
    "~/Library/Caches/com.neonwatty.Foil",
  ]
end
