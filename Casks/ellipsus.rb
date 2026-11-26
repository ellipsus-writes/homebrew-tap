cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "0d63043dccdfcd13caa72eb7cbde179a4acc863d0a7b5bf56c6c0fc8ad65cdbc",
         intel: "587e046d4bc095f3838235d8289b91b53edb15f981521f07c018301eb6c5a6b8"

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
