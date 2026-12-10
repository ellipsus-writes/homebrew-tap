cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.16"
  sha256 arm:   "0968b62a1c9c7628ddd5d18c0a13f088f86bfde880f5033862ae47922b0be2a4",
         intel: "f6c94808b1ea6c4aa4d54728c6c450345de31fcafe6b6b913ae8c7b36813fd1a"

  url "https://desktop-releases.ellipsus.com/production/darwin/#{arch}/squirrel/Ellipsus-#{version}-#{arch}.dmg"
  name "Ellipsus"
  desc "Write like a human"
  homepage "https://ellipsus.com/"

  livecheck do
    url "https://desktop-releases.ellipsus.com/production/darwin/arm64/squirrel/RELEASES.json"
    strategy :json do |json|
      json["currentRelease"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Ellipsus.app"
end
