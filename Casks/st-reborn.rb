cask "st-reborn" do
  version "1.26.1"
  sha256 "225b9fa93afb7fe84d3d9d501e68025e60ef428a5828fe342a96c6768587d1b7"

  url "https://github.com/JRpersonal/streborn/releases/download/v#{version}/STR-macOS.dmg"
  name "ST Reborn"
  desc "Cloud-free revival for Bose SoundTouch speakers (unofficial)"
  homepage "https://st-reborn.de/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself in place (it swaps its own bundle), so brew must not
  # fight it on `brew upgrade`.
  auto_updates true
  depends_on macos: :monterey

  app "ST Reborn.app"
  binary "#{appdir}/ST Reborn.app/Contents/MacOS/strctl"

  zap trash: [
    "~/Library/Application Support/ST Reborn",
    "~/Library/Application Support/STReborn",
    "~/Library/Caches/de.st-reborn.app",
    "~/Library/Caches/STReborn",
    "~/Library/HTTPStorages/de.st-reborn.app",
    "~/Library/Preferences/de.st-reborn.app.plist",
    "~/Library/Saved Application State/de.st-reborn.app.savedState",
    "~/Library/WebKit/de.st-reborn.app",
  ]
end
