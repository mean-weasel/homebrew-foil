cask "foil" do
  version "1.18.2"
  sha256 "05dbe431d749d29d0df087e950a71c633e30461d11c9d948e3fcb6dbcca9b555"

  url "https://github.com/usefoil/foil/releases/download/v1.18.2/Foil-1.18.2-macos.dmg"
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
