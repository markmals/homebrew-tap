cask "forklift@3" do
  version "3.5.8"
  sha256 "0d7c4a2b8045eb6e700001cef73a1c80058c7829a8bd8eada45efa4d35cc5207"

  url "https://download.binarynights.com/ForkLift#{version}.zip"
  name "ForkLift"
  desc "Finder replacement and FTP, SFTP, WebDAV and Amazon s3 client"
  homepage "https://binarynights.com/"

  # ForkLift 3 is discontinued: its Sparkle feed now only announces ForkLift 4.
  livecheck do
    skip "Discontinued"
  end

  auto_updates true
  # ForkLift 4 ships as the same ForkLift.app, so the two cannot share /Applications.
  conflicts_with cask: "forklift"

  app "ForkLift.app"

  uninstall launchctl: [
              "com.binarynights.ForkLiftHelper",
              "com.binarynights.ForkLiftMini",
            ],
            quit:      [
              "com.binarynights.ForkLift-3",
              "com.binarynights.ForkLiftMini",
            ],
            delete:    "/Library/PrivilegedHelperTools/com.binarynights.ForkLiftHelper"

  zap trash: [
    "~/Library/Application Support/ForkLift",
    "~/Library/Caches/com.binarynights.ForkLift-3",
    "~/Library/Cookies/com.binarynights.ForkLift-3.binarycookies",
    "~/Library/HTTPStorages/com.binarynights.ForkLift-3",
    "~/Library/Logs/ForkLift",
    "~/Library/Logs/ForkLiftMini",
    "~/Library/Preferences/com.binarynights.ForkLift-3.plist",
    "~/Library/Preferences/com.binarynights.ForkLiftMini.plist",
    "~/Library/Saved Application State/com.binarynights.ForkLift-3.savedState",
  ]
end
