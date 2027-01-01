cask "vibe-terminal" do
  version "1.1.7"
  sha256 "92ab5cf15006f50a29e5153c3da7bfc7b2387050904b9fe5a0f03aa4647d29c2"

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
