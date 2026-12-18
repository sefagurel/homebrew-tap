cask "claude-git-sync" do
  version "0.1.0"
  sha256 "3862f0166b5e954eb7186dbf22c8047480e84d1bb6a23b8412765c14325802cb"

  url "https://github.com/sefagurel/claude-git-sync/releases/download/v#{version}/Claude-Git-Sync-#{version}.dmg"
  name "Claude Git Sync"
  desc "Sync Claude Code sessions across Macs and accounts with a private Git repo"
  homepage "https://github.com/sefagurel/claude-git-sync"

  livecheck do
    url :url
    strategy :github_latest
  end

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
