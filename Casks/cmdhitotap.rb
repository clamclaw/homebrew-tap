cask "cmdhitotap" do
  version "1.0.1"
  sha256 "e9e7d9e99d1e7447cc85d8b9de97e8e105d2e2cbd79b7870018f9eaad949d87f"

  url "https://github.com/clamclaw/cmdhitotap/releases/download/v#{version}/CMD-HitoTap.dmg"
  name "CMD HitoTap"
  desc "Switch to Eisu or Kana by pressing the left or right Command key alone"
  homepage "https://clamwake.com/cmdhitotap/"

  livecheck do
    url "https://github.com/clamclaw/cmdhitotap/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CMD HitoTap.app"

  uninstall quit: "com.clamwake.cmdhitotap"

  zap login_item: "CMD HitoTap",
      trash:      [
        "~/Library/Caches/com.clamwake.cmdhitotap",
        "~/Library/HTTPStorages/com.clamwake.cmdhitotap",
        "~/Library/Preferences/com.clamwake.cmdhitotap.plist",
      ]
end
