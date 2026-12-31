cask "vibe-terminal" do
  version "1.1.3"
  sha256 "1bfad84179cd51de5c6d83eb5dabe8640a677a551c5a0a13dd30beb283383f29"

  url "https://github.com/usageflow/homebrew-tap/releases/download/vibe-terminal-v#{version}/VibeTerminal-#{version}-arm64.zip"
  name "Vibe Terminal"
  desc "Native terminal for Claude Code and Codex sessions"
  homepage "https://usageflow.io/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Vibe Terminal.app"

  caveats <<~EOS
    This build is not notarized, so macOS blocks the first launch.
    Open the app once, then go to System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
