cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "6d67a5ef9c4590abc0d76fa415c6c88e60319426266326df007986577328fa06",
         intel: "faa16ea4d8c81d4b39141ab3ab23e8b9a3a4ae515cd0ff0ac71a0c7de1350147"

  url "https://desktop-releases.ellipsus.com/production/darwin/#{arch}/squirrel/Ellipsus-#{version}-#{arch}.dmg"
  name "Ellipsus"
  desc "Writing app"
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
