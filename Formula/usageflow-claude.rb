class UsageflowClaude < Formula
  desc "Run Claude Code through UsageFlow policy checks and metering"
  homepage "https://usageflow.io"
  url "https://github.com/usageflow/usageflow-go-middleware/archive/refs/tags/v2.10.0.tar.gz"
  sha256 "27c797218c544f066db9fbc32f10ee74d08d329839d97204fd9452524952e978"
  license "MIT"
  head "https://github.com/usageflow/usageflow-go-middleware.git", branch: "main"

  bottle do
    root_url "https://github.com/usageflow/homebrew-tap/releases/download/usageflow-cli-v2.10.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "e0c66913498092683bb0b0d9443056bc8d086e6a9012a28a7ed0a34f95abe25e"
    sha256 cellar: :any_skip_relocation, ventura:       "85de041337731bcf7593d6bf58c5da41f19d325014590549622a4a15fc47919d"
  end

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
