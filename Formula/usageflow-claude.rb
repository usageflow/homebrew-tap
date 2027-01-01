class UsageflowClaude < Formula
  desc "Run Claude Code through UsageFlow policy checks and metering"
  homepage "https://usageflow.io"
  url "https://github.com/usageflow/usageflow-go-middleware/archive/refs/tags/v2.10.0.tar.gz"
  sha256 "27c797218c544f066db9fbc32f10ee74d08d329839d97204fd9452524952e978"
  license "MIT"
  head "https://github.com/usageflow/usageflow-go-middleware.git", branch: "main"

  bottle do
    root_url "https://github.com/usageflow/homebrew-tap/releases/download/usageflow-cli-v2.9.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "216ae4976f061e80cad73dc39cd606dcd5e9f69ce44394d3b34f50100e9b511c"
    sha256 cellar: :any_skip_relocation, ventura:       "6501920d0fb86a562169a7bccc1f74eab5dc8c39bd3bdb999da278cb9fe0d912"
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
