cask "foil" do
  version "1.19.0"
  sha256 "5ad521b258083e25af5d9d9f4b57f2e7e8576628cced1ee313e3ff8ed9144ad8"

  url "https://github.com/usefoil/foil/releases/download/v1.19.0/Foil-1.19.0-macos.dmg"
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
