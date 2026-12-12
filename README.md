# Homebrew tap for Real

[Real: Agent Spaces](https://real-agents.dev/) is a free, open-source Mac app for running many Claude Code and Codex
sessions at once. Source: [RazinAleksandr/real-app](https://github.com/RazinAleksandr/real-app).

```sh
brew install --cask razinaleksandr/real/real
```

Real updates itself, so `brew upgrade` leaves it alone unless you pass `--greedy`. Needs a Mac with Apple silicon
and macOS 13.3 or later.

`brew uninstall --cask real` removes the app. `brew uninstall --zap --cask real` also removes Real's settings and
data (`~/.config/orbit` and its caches); the agent logins you made for a Space (`~/.claude-accounts`,
`~/.codex-accounts`) stay.

The cask is updated with every release of Real (`app/release.sh` in the main repository).
