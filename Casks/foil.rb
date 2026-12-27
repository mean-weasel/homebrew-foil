cask "foil" do
  version "1.18.0"
  sha256 "5f0ae7548fe237fac21912ded3feaf6c4f907b0040ce300618941c07a719d952"

  url "https://github.com/usefoil/foil/releases/download/v1.18.0/Foil-1.18.0-macos.dmg"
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
