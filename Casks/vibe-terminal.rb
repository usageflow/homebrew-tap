cask "vibe-terminal" do
  version "0.1.0"
  sha256 "52de9d42471f1bf958e123ef1662b7f448712a09f73e877d7aa4290708910894"

  url "https://github.com/usageflow/homebrew-tap/releases/download/vibe-terminal-v#{version}/VibeTerminal-#{version}-arm64.zip"
  name "Vibe Terminal"
  desc "Native terminal for Claude Code and Codex sessions"
  homepage "https://usageflow.io/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Vibe Terminal.app"

  caveats <<~EOS
    This preview build is not notarized, so macOS blocks the first launch.
    Open the app once, then go to System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
