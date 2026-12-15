cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.18"
  sha256 arm:   "6208e5de2e0926e23710197629e9ce83ab31bf674c0d031593de5cd66ec39f71",
         intel: "d6fc9ea4ef8e635aeac8261361c7936aed916bce8b10faef860cb7cf77757045"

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
