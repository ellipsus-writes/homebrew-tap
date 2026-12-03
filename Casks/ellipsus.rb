cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.13"
  sha256 arm:   "1590362841be2f0944188a3c9d92074238b0ab3723f2715ed84e7904ea3d44bd",
         intel: "7bb5c553ad153586ab8fb3fe5a59cf8f078d792a1dbeffc216a7423f888d6f72"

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
