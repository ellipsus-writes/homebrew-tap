cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.9"
  sha256 arm:   "d4a279cc5a694186d1921ed2361d1fa3438e0e2dee297c97cf74f3347671662c",
         intel: "8240e6fe4a0be81cdea8a4767de7daa51ec2831de9a768ca82b6cc2feaec3696"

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
