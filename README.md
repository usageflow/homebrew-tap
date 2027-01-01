# UsageFlow Homebrew tap

```bash
brew install usageflow/tap/usageflow-claude   # Claude Code through UsageFlow
brew install usageflow/tap/usageflow-codex    # Codex through UsageFlow
```

Then run `usageflow-claude` or `usageflow-codex` from your project directory. The first run opens your
browser to connect the machine to your UsageFlow account.

Requires macOS. Claude Code and Codex are installed separately.

To upgrade, use the full name:

```bash
brew update
brew upgrade usageflow/tap/usageflow-claude
brew upgrade usageflow/tap/usageflow-codex
```

Homebrew can skip a formula from a tap it does not trust yet when you run `brew upgrade` alone. The full name
trusts that formula, and later plain upgrades include it.

## Vibe Terminal (preview)

```bash
brew install --cask usageflow/tap/vibe-terminal
```

Apple Silicon, macOS 14 or newer. The build is not notarized: open the app once, then click **Open Anyway** in
System Settings > Privacy & Security.

### License

Vibe Terminal is proprietary software, © Ronen Albagli. It is free to install and use under the
[Vibe Terminal License Agreement](LICENSE-vibe-terminal). Redistribution, modification and reverse
engineering are not permitted. Third-party components keep their own licenses.
