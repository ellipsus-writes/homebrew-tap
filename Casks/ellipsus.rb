cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.6"
  sha256 arm:   "dd652657abb7c5c3726869f776439277a78ebea7c8b3f8ad4f18f07281889e56",
         intel: "b86dbccdd1105c585aa84b8bd1cbe23451ae76f878f5d27b67f650c476c4e612"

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
