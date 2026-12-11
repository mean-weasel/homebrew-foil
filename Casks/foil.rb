cask "foil" do
  version "1.16.1"
  sha256 "91a702ac5ef01d33740d203b7a1011a9b116f836102768f19324c8ce2dd3b3b3"

  url "https://github.com/usefoil/foil/releases/download/v1.16.1/Foil-1.16.1-macos.dmg"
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
