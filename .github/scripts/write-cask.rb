require "fileutils"

VERSION_PATTERN = /\A\d+\.\d+\.\d+\z/
SHA256_PATTERN = /\A\h{64}\z/

def read_input(name, pattern)
  value = ENV.fetch(name)
  abort "#{name} is not valid: #{value.inspect}" unless pattern.match?(value)
  value
end

version = read_input("VERSION", VERSION_PATTERN)
sha256_arm64 = read_input("SHA256_ARM64", SHA256_PATTERN)
sha256_x64 = read_input("SHA256_X64", SHA256_PATTERN)

cask = format(<<~'CASK', version: version, sha256_arm64: sha256_arm64, sha256_x64: sha256_x64)
  cask "ellipsus" do
    arch arm: "arm64", intel: "x64"

    version "%<version>s"
    sha256 arm:   "%<sha256_arm64>s",
           intel: "%<sha256_x64>s"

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
CASK

casks_dir = File.expand_path("../../Casks", __dir__)
FileUtils.mkdir_p(casks_dir)
File.write(File.join(casks_dir, "ellipsus.rb"), cask)
puts "wrote Casks/ellipsus.rb for #{version}"
