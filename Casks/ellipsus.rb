cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "80b48dbb90e480e5c2c0adb64c71e76e7cbaab53a194b86e18a1b6d3216395a8",
         intel: "ad54e009bc8faf829121f73ace024a044ea7ed057ad0329625a17e81977791ba"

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
