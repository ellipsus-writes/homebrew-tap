cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.7"
  sha256 arm:   "f0bb63d27a10ed6a0dd3828b696669d9439d14b60d13cded570541b118cec1b1",
         intel: "02769ada147d419a680eb082bcccf16313390367f53b0cdcd6856da3c8c50897"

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
