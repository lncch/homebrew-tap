# Install with:
#   brew install --cask lncch/tap/plugd
# Plugd updates itself after that, so Homebrew leaves updates to the app.
cask "plugd" do
  version "0.4.0"
  sha256 "fd17b28b7fa853425dc3c2b401d285a5cacf54a80cc4d1dc8a1d9f2d2509a88c"

  url "https://github.com/lncch/Plugd/releases/download/v#{version}/Plugd.dmg"
  name "Plugd"
  desc "Sets up and opens FORScan, and reads engine codes and live data"
  homepage "https://plugd.almoayyad.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Plugd.app"

  zap trash: [
    "~/Library/Application Support/Plugd",
    "~/Library/Preferences/dev.almoayyad.plugd.plist",
  ]
end
