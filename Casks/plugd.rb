# Install with:
#   brew install --cask lncch/tap/plugd
# Plugd updates itself after that, so Homebrew leaves updates to the app.
cask "plugd" do
  version "0.5.1"
  sha256 "3b702478054bc8bbfa1df0a0d27747a9dbda08324125f6b4821b3043e56123da"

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
