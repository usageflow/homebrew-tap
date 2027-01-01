class UsageflowCodex < Formula
  desc "Run Codex through UsageFlow policy checks and metering"
  homepage "https://usageflow.io"
  url "https://github.com/usageflow/usageflow-go-middleware/archive/refs/tags/v2.10.0.tar.gz"
  sha256 "27c797218c544f066db9fbc32f10ee74d08d329839d97204fd9452524952e978"
  license "MIT"
  head "https://github.com/usageflow/usageflow-go-middleware.git", branch: "main"

  bottle do
    root_url "https://github.com/usageflow/homebrew-tap/releases/download/usageflow-cli-v2.10.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "40e3d255adfd7e8d2eb742e9d814ecd0d85f8918cad578f11e232bae8483a22c"
    sha256 cellar: :any_skip_relocation, ventura:       "e299b09fa269ddb8497653561acec4d1b79461284bbc5c10005c90aafbe25200"
  end

  depends_on "go" => :build
  depends_on :macos

  def install
    ENV["CGO_ENABLED"] = "1" # macOS Keychain storage needs cgo
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.buildVersion=#{version}"), "./cmd/usageflow-codex"
  end

  def caveats
    <<~EOS
      Run from your project directory:
        usageflow-codex
      The first run opens your browser to connect this machine to UsageFlow.
      Codex itself is not installed by this formula; it is found on your PATH.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/usageflow-codex --version")
  end
end
