# Install with:
#   brew install --cask lncch/tap/plugd
# Plugd updates itself after that, so Homebrew leaves updates to the app.
cask "plugd" do
  version "0.5.0"
  sha256 "a67e6e05ee35792ba1f300c4ef67df131616912fc6ffc9f80b4dc432413f1588"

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
