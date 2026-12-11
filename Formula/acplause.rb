class Acplause < Formula
  desc "ACP v2 agent for OpenAI-compatible APIs"
  homepage "https://github.com/anesthetised/acplause"
  url "https://github.com/anesthetised/acplause/releases/download/v0.202612.0/acplause_v0.202612.0_source.tar.gz"
  version "v0.202612.0"
  sha256 "a6b7aeee6e8bc548b580ad3fa183e657e723419ea8f25d051e91bb011a95e063"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = %w[-s -w -X main.buildVersion=v0.202612.0 -X main.buildCommit=50fa650cac58cd01838adfc0c5a563aad5c95bd1]
    system "go", "build", *std_go_args(ldflags:), "./cmd/acplause"
  end

  test do
    assert_match "acplause v0.202612.0 (commit 50fa650cac58cd01838adfc0c5a563aad5c95bd1)", shell_output("#{bin}/acplause --version 2>&1")
  end
end
