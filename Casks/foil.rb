cask "foil" do
  version "1.17.1"
  sha256 "8961e1c66f208a279acf473a1dd49b773fb34ad325cd64dfd763e710ba596d92"

  url "https://github.com/usefoil/foil/releases/download/v1.17.1/Foil-1.17.1-macos.dmg"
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
