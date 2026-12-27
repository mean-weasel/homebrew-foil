cask "foil" do
  version "1.18.1"
  sha256 "cbcaf3803932f15eebfc72fcd05319b0a4de353c2535e12056082df14d085feb"

  url "https://github.com/usefoil/foil/releases/download/v1.18.1/Foil-1.18.1-macos.dmg"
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
