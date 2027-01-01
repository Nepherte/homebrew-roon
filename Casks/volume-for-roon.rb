cask "volume-for-roon" do
  version "1.8.0"
  sha256 "ff45c12ca54569d500797cc627cbe87c4036c3f02af33524da7c54b1ecf88a93"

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
