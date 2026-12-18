class Acplause < Formula
  desc "ACP v2 agent for OpenAI-compatible APIs"
  homepage "https://github.com/anesthetised/acplause"
  url "https://github.com/anesthetised/acplause/releases/download/v0.202612.2/acplause_v0.202612.2_source.tar.gz"
  version "v0.202612.2"
  sha256 "d9a6419a8c86a6d6e23d450623dbcf8e3c90d4c06c6afb0e37106c5d3eebd0ac"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = %w[-s -w -X main.buildVersion=v0.202612.2 -X main.buildCommit=7e5b99bc30bf6ce2f6320abe08111751594736e6]
    system "go", "build", *std_go_args(ldflags:), "./cmd/acplause"
  end

  test do
    assert_match "acplause v0.202612.2 (commit 7e5b99bc30bf6ce2f6320abe08111751594736e6)", shell_output("#{bin}/acplause --version 2>&1")
  end
end
