class UsageflowClaude < Formula
  desc "Run Claude Code through UsageFlow policy checks and metering"
  homepage "https://usageflow.io"
  url "https://github.com/usageflow/usageflow-go-middleware/archive/refs/tags/v2.9.1.tar.gz"
  sha256 "d11c33bad9e2c9da988476c1e6186c3448f1d40d3d4fc07c800dbb41c7e7762b"
  license "MIT"
  head "https://github.com/usageflow/usageflow-go-middleware.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  def install
    ENV["CGO_ENABLED"] = "1" # macOS Keychain storage needs cgo
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.buildVersion=#{version}"), "./cmd/usageflow-claude"
  end

  def caveats
    <<~EOS
      Run from your project directory:
        usageflow-claude
      The first run opens your browser to connect this machine to UsageFlow.
      Claude Code itself is not installed by this formula; it is found on your PATH.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/usageflow-claude --version")
  end
end
