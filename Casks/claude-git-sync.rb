cask "claude-git-sync" do
  version "0.1.2"
  sha256 "6982689e9692f04ba2b493949deacead2ffda999b80273053c4d84b6f250be83"

  url "https://github.com/sefagurel/claude-git-sync/releases/download/v#{version}/Claude-Git-Sync-#{version}.dmg"
  name "Claude Git Sync"
  desc "Sync Claude Code sessions across Macs and accounts with a private Git repo"
  homepage "https://github.com/sefagurel/claude-git-sync"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Claude Git Sync.app"

  uninstall quit: "com.sefagurel.claude-git-sync"

  zap trash: [
    "~/.local/share/claude-git-sync",
    "~/Library/Preferences/com.sefagurel.claude-git-sync.plist",
  ]

  caveats <<~EOS
    Claude Git Sync needs git: xcode-select --install
    For a GitHub repository, install and sign in to the GitHub CLI:
      brew install gh
      gh auth login
  EOS
end
