cask "volume-for-roon" do
  version "1.7.2"
  sha256 "99c4ed50e530c3c173a9029f97a6a94562ce45b189794b41cfd810f31c0ebf0b"

  url "https://github.com/lawrencebrown/volume-for-roon/releases/download/v#{version}/VolumeForRoon-#{version}.dmg"
  name "Volume for Roon"
  desc "Control Roon from the menu bar or a mini player"
  homepage "https://volume-for-roon.lawrencebrown.eu/"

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
