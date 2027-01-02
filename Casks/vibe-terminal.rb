cask "vibe-terminal" do
  version "1.1.10"
  sha256 "0de3d42224a1fe594758098f81ef80c496f55f000f12c98726a2433806e37f40"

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
