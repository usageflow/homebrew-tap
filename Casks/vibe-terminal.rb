cask "vibe-terminal" do
  version "1.0.1"
  sha256 "379a2a1f5d6c5365618846544a383ee68af77187e063aa067d72f0d2119363df"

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
