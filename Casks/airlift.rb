cask "airlift" do
  version "0.1.0"
  sha256 "3b733108bb5bbbaf7874d0355e3eff001697c0b5183b7b9b26e57cf0f4610368"

  url "https://github.com/markmals/airlift/releases/download/v#{version}/Airlift.zip"
  name "Airlift"
  desc "Play local videos on AirPlay TVs that refuse files from a Mac"
  homepage "https://github.com/markmals/airlift"

  app "Airlift.app"
end
