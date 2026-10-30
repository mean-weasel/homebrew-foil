cask "foil" do
  version "1.16.0"
  sha256 "ee8b75e18201265e6395bce4c5053442b53acb6c81de31d6435c0c5c4e3a48c0"

  url "https://github.com/usefoil/foil/releases/download/v1.16.0/Foil-1.16.0-macos.dmg"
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
