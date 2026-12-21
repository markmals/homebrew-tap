cask "bitrig" do
  version "0.38.0"
  sha256 "6a3204484eee213c123e4a1a3360b89c2d34e9388172b76116d9279a6123527f"

  url "https://downloads.bitrig.com/bitrig-#{version}.zip"
  name "Bitrig"
  desc "Build and ship native Swift apps with AI"
  homepage "https://bitrig.com/"

  livecheck do
    url "https://bitrig.com/updates/mac/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Bitrig.app"
end
