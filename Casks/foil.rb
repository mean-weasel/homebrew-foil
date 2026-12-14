cask "foil" do
  version "1.16.2"
  sha256 "f37ce003c47ce40cfb6d5ea7b19079e912e0c2b4de3d85bc1c85caedd82bfcb9"

  url "https://github.com/usefoil/foil/releases/download/v1.16.2/Foil-1.16.2-macos.dmg"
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
