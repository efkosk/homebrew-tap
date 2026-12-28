cask "efclip" do
  version "1.0.7"
  sha256 "f0c433619288f62f80797326a102f805a05a5d0a4f7a75fa5640142bcd009287"

  url "https://cdn.efkey.app/efclip/EFClip-#{version}.dmg"
  name "EFClip"
  desc "Clipboard history in the menu bar, synced with the EFKey iPhone keyboard"
  homepage "https://efclip.app/"

  livecheck do
    url "https://efclip.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "EFClip.app"

  uninstall quit: "eu.eef.efclip"

  zap trash: [
    "~/Library/Application Scripts/eu.eef.efclip",
    "~/Library/Caches/eu.eef.efclip",
    "~/Library/Containers/eu.eef.efclip",
  ]
end
