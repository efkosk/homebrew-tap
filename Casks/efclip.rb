cask "efclip" do
  version "1.0.10"
  sha256 "81f50139f8b0d3c6e5e94ecae5ffd97d75688b68f777d26cab800e4131dd6d2c"

  url "https://cdn.efkey.app/efclip/EFClip-#{version}.dmg"
  name "EFClip"
  desc "Clipboard history in the menu bar, synced with the EFKey iPhone keyboard"
  homepage "https://efclip.app/"

  livecheck do
    url "https://efclip.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "EFClip.app"

  uninstall quit: "eu.eef.efclip"

  zap trash: [
    "~/Library/Application Scripts/eu.eef.efclip",
    "~/Library/Caches/eu.eef.efclip",
    "~/Library/Containers/eu.eef.efclip",
  ]
end
