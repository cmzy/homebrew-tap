cask "geetree" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.1"
  sha256 arm:   "60a7ccf74c735654ba5f8a5be64b034c8b17deda464388c55e67c300beb580fc",
         intel: "9c4419c1947ab9522e2c5572c61d1c8fc2f6e746f455c8326d22f7071a65664a"

  url "https://github.com/cmzy/geetree/releases/download/v#{version}/GeeTree_#{arch}.dmg",
      verified: "github.com/cmzy/geetree/"
  name "GeeTree"
  desc "Pure-GPU-rendered, professional Git client"
  homepage "https://geetree.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # No `auto_updates`: `brew upgrade` upgrades GeeTree like any cask. The app also updates
  # itself; brew, which does not see that, then reinstalls the version already running.
  depends_on macos: :monterey

  app "GeeTree.app"

  # The bundle identifier is app.geetree.GeeTree (crates/geetree-app/Cargo.toml), and the
  # directories below are the ones the app writes (geetree_agent::paths; a test there holds
  # this list to them). The login item is a LaunchAgent of the same label.
  #
  # `uninstall` runs on every `brew upgrade` too (only `signal` is skipped then), so it only
  # quits the app, which brew opens again afterwards. What the app put outside its bundle at
  # the user's request — the `geetree` command, its entries in AI agents' MCP configurations,
  # the login item — goes with the zap: `geetree --uninstall` (geetree_ui::uninstall) takes away
  # what is this installation's, asking for an administrator's password when the command is in
  # /usr/local/bin; it runs before the app is removed, and is skipped when the app is gone.
  uninstall quit: "app.geetree.GeeTree"

  zap launchctl: "app.geetree.GeeTree",
      script:    {
        executable:   "/bin/sh",
        args:         ["-c", 'test ! -x "$0" || "$0" --uninstall', "#{appdir}/GeeTree.app/Contents/MacOS/geetree"],
        must_succeed: false,
      },
      trash:     [
        "~/Library/Application Scripts/app.geetree.GeeTree.Finder",
        "~/Library/Application Support/app.geetree.GeeTree",
        "~/Library/Caches/app.geetree.GeeTree",
        "~/Library/Containers/app.geetree.GeeTree.Finder",
        "~/Library/HTTPStorages/app.geetree.GeeTree",
        "~/Library/LaunchAgents/app.geetree.GeeTree.plist",
        "~/Library/Preferences/app.geetree.GeeTree.plist",
        "~/Library/Saved Application State/app.geetree.GeeTree.savedState",
      ]
end
