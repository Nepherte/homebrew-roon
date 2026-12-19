cask "volume-for-roon" do
  version "1.7.1"
  sha256 "c100e549f80ddd74856ca127444bb41b5e453565291973445c94439a3a687fd2"

  url "https://github.com/lawrencebrown/volume-for-roon/releases/download/v#{version}/VolumeForRoon-#{version}.dmg"
  name "Volume for Roon"
  desc "Control Roon from the menu bar or a mini player"
  homepage "https://volume-for-roon.lawrencebrown.eu"

  livecheck do
    url :url
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: :ventura

  app "Volume for Roon.app"

  uninstall quit: "com.lawrencebrown.RoonVolume"

  zap trash: [
    "~/Library/Application Support/RoonVolume",
    "~/Library/Logs/roon-volume.log",
  ]
end
