cask "geecompare" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "07d724e7f1a74a534265b5da7f305ff4cb68a9aa9a74fd150b16ee0ecaadf1be",
         intel: "06859bcd67f2f301c38fc6dd3b3c6cc172cf65b852e293d836c5ec82c2a1ae6d"

  url "https://github.com/cmzy/geecompare/releases/download/v#{version}/GeeCompare_#{arch}.dmg",
      verified: "github.com/cmzy/geecompare/"
  name "GeeCompare"
  desc "Compare and merge folders, text, tables, pictures and more"
  homepage "https://github.com/cmzy/geecompare"

  livecheck do
    url :url
    strategy :github_latest
  end

  # No `auto_updates`: `brew upgrade` upgrades GeeCompare like any cask. The app also updates
  # itself; brew, which does not see that, then reinstalls the version already running.
  depends_on macos: ">= :monterey"

  app "GeeCompare.app"
  binary "#{appdir}/GeeCompare.app/Contents/MacOS/geecompare"

  zap trash: [
    "~/Library/Application Support/app.geecompare.GeeCompare",
    "~/Library/Caches/app.geecompare.GeeCompare",
    "~/Library/Logs/GeeCompare",
    "~/Library/Preferences/app.geecompare.GeeCompare.plist",
    "~/Library/Saved Application State/app.geecompare.GeeCompare.savedState",
  ]
end
