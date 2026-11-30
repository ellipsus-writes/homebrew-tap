cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.8"
  sha256 arm:   "1c460caccdb8df92ccccc78bf70eaf2da93cb151b117981bff0347dc4d5be7e4",
         intel: "8eb900cc2efe420bf0333263431ffa98ced16ed3a8b6e6dba2f71e646d53bf83"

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
