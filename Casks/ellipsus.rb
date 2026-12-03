cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.12"
  sha256 arm:   "0c34cb66e74fa43a8de80f2ee8d9f9d3591adf0aa0cf1ecb637a88ee6536d32b",
         intel: "de2404674b97a2b2e8720ffc0f10e71682b81c2608635d3bbf1b257d637532e2"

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
