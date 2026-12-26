cask "stayawake" do
  version "1.5.0"
  sha256 "80523ee7e890192a06f9971be34cd97e09e7df4a4e5fd8f03a29a897ca626b4f"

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
