cask "foil" do
  version "1.17.0"
  sha256 "8725deec14b6de332924c6b3e7c7257952ef310f742f48895ac8d3842be835f9"

  url "https://github.com/usefoil/foil/releases/download/v1.17.0/Foil-1.17.0-macos.dmg"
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
