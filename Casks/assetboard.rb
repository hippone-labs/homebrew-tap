cask "assetboard" do
  version "2026.12.2"
  sha256 "84070366ba5c7082ad8614003515091f035bfdf95aadd73984eea41371dd4a2d"

  url "https://github.com/hippone-labs/assetboard/releases/download/v#{version}/Assetboard-macOS-arm64-#{version}.dmg",
      verified: "github.com/hippone-labs/assetboard/"
  name "Assetboard"
  desc "Local-first board for domains, servers, AI plan quotas, and subscriptions"
  homepage "https://assetboard.app/"

  livecheck do
    url "https://assetboard.app/downloads/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Assetboard.app"
  binary "#{appdir}/Assetboard.app/Contents/MacOS/assetboard-cli"

  zap trash: [
    "~/Library/Application Support/Assetboard",
    "~/Library/Caches/studio.assetboard.local",
    "~/Library/HTTPStorages/studio.assetboard.local",
    "~/Library/Preferences/studio.assetboard.local.plist",
    "~/Library/Saved Application State/studio.assetboard.local.savedState",
  ]
end
