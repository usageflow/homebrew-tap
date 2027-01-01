class UsageflowCodex < Formula
  desc "Run Codex through UsageFlow policy checks and metering"
  homepage "https://usageflow.io"
  url "https://github.com/usageflow/usageflow-go-middleware/archive/refs/tags/v2.10.0.tar.gz"
  sha256 "27c797218c544f066db9fbc32f10ee74d08d329839d97204fd9452524952e978"
  license "MIT"
  head "https://github.com/usageflow/usageflow-go-middleware.git", branch: "main"

  bottle do
    root_url "https://github.com/usageflow/homebrew-tap/releases/download/usageflow-cli-v2.9.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "9ead2cdbc8f9285c66235dd9e20986ff4c6b90f70a56cb9e2c34404643497e42"
    sha256 cellar: :any_skip_relocation, ventura:       "fa01a268a6f07c242521ffe15e78154110803694ddb8c72d1e36ae3aeb1ec512"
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
