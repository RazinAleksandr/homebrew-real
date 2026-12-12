cask "real" do
  version "0.7.0"
  sha256 "8caaf2262b690157749f55ddf48e9658063cf5ffaa925f7c5cfa6b668f8bce11"

  url "https://github.com/RazinAleksandr/real-app/releases/download/v#{version}/Real.dmg",
      verified: "github.com/RazinAleksandr/real-app/"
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
  depends_on macos: ">= :ventura"

  app "Real.app"

  # Agent logins made for a Space (~/.claude-accounts, ~/.codex-accounts) are left alone: they are the user's accounts.
  zap trash: [
    "~/.config/orbit",
    "~/Library/Caches/local.orbit.app",
    "~/Library/HTTPStorages/local.orbit.app",
    "~/Library/Preferences/local.orbit.app.plist",
    "~/Library/Saved Application State/local.orbit.app.savedState",
    "~/Library/WebKit/local.orbit.app",
  ]
end
