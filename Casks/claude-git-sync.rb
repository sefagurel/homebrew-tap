cask "claude-git-sync" do
  version "0.1.1"
  sha256 "e8e86ecd720c0ceeaad69daabac7b4ae0af1074a908fe61e449ffaaa7d81b3b9"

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
