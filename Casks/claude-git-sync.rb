cask "claude-git-sync" do
  version "0.1.3"
  sha256 "e4f5bf0c1482a9b334a27231c4c384a91608809eccbe0684f1526fcd083ed688"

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
