cask "stayawake" do
  version "1.5.1"
  sha256 "bd765d1fa5b361f81a2a73cf53058409e02a2c5fe2a79880908d938add90f923"

  url "https://github.com/pratiknayakprojects-dev/StayAwake/releases/download/v#{version}/StayAwake.dmg"
  name "StayAwake"
  desc "Menu bar app that keeps the Mac awake, including with the lid closed"
  homepage "https://pratiknayakprojects-dev.github.io/StayAwake/"

  depends_on macos: :ventura

  app "StayAwake.app"

  zap trash: [
    "~/Library/Preferences/com.pratiknayak.stayawake.plist",
    "~/Library/Caches/com.pratiknayak.stayawake",
  ]
end
