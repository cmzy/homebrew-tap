cask "geecompare" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "4e8d1d25651c7a5ac7fbca06d6902b2c7e55c753ed519b9677e07625229629da",
         intel: "dccd09e6fbc5203dbf85053b5dd59b9a6193978e4fb7498a681106d688c87f6c"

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
