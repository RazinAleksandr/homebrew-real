cask "real" do
  version "0.13.0"
  sha256 "387fd66baa861cabfe45aaa56e5a20b596a62f0d7e8cd3e614168cbff0d84bb4"

  url "https://github.com/RazinAleksandr/real-app/releases/download/v#{version}/Real.dmg"
  name "Real"
  name "Real: Agent Spaces"
  desc "Run many Claude Code and Codex sessions in Spaces with a live map"
  homepage "https://real-agents.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Real.app"

  # The agent logins made for a Space (~/.claude-accounts, ~/.codex-accounts) stay: they are the user's accounts
  zap trash: [
    "~/.config/orbit",
    "~/Library/Caches/local.orbit.app",
    "~/Library/HTTPStorages/local.orbit.app",
    "~/Library/Preferences/local.orbit.app.plist",
    "~/Library/Saved Application State/local.orbit.app.savedState",
    "~/Library/WebKit/local.orbit.app",
  ]
end
