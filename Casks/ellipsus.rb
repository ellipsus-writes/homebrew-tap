cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.10"
  sha256 arm:   "2ea1a153e322fb91236ae61a1881b914281efb5eb3ba7748eb2e8ef20ddd30b3",
         intel: "c9fa15cc369dcc9f9d3eca8efce34382fcc7814e633c12036a600c02a74a5043"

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
