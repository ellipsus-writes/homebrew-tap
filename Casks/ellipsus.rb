cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.11"
  sha256 arm:   "0e4fbb87715d0061a7c24d14a6b14b4fdf549912e463cd801ba33a749529ffb1",
         intel: "f7d135500b53021cf997dd236ed21955b47a5fdb72df3c5bc7a7058b969574b2"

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
