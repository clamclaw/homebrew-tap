cask "cmdhitotap" do
  version "1.0.2"
  sha256 "3ca8e000121014ab3ac349092e7ad9329383a68112e128f9a99bce7034156039"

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
