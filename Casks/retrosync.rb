cask "retrosync" do
  version "0.1.0"

  on_arm do
    sha256 "e8034cb386bfa4dde69235f8afe70abeb2043acae703cbc51e1e3c30939b4b29"
    url "https://github.com/tvcsantos/retrosync/releases/download/v#{version}/retrosync-#{version}-arm64.dmg"
  end

  on_intel do
    sha256 "b3aca7b0227e892750d44081dc6e024ad8916a55c8700caccdc2aaad0396488a"
    url "https://github.com/tvcsantos/retrosync/releases/download/v#{version}/retrosync-#{version}-x64.dmg"
  end

  name "RetroSync"
  desc "Desktop app for managing retro game ROM libraries"
  homepage "https://tvcsantos.github.io/romio/"

  livecheck do
    url "https://github.com/tvcsantos/retrosync/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "RetroSync.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/RetroSync.app"]
  end

  zap trash: [
    "~/Library/Application Support/retrosync",
    "~/Library/Caches/com.electron.app",
    "~/Library/Preferences/com.electron.app.plist",
    "~/Library/Saved Application State/com.electron.app.savedState",
  ]
end
