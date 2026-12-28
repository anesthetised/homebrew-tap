class Acplause < Formula
  desc "ACP v2 agent for OpenAI-compatible APIs"
  homepage "https://github.com/anesthetised/acplause"
  url "https://github.com/anesthetised/acplause/releases/download/v0.202612.4/acplause_v0.202612.4_source.tar.gz"
  version "v0.202612.4"
  sha256 "ee4245d9c071340b8350acce3a620b907b88ede9b07e9e8a67a05f8b3c18ec9b"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = %w[-s -w -X main.buildVersion=v0.202612.4 -X main.buildCommit=ab4ce1d209b78f0db0d3f9d552ea2c9cb03b9688]
    system "go", "build", *std_go_args(ldflags:), "./cmd/acplause"
  end

  test do
    assert_match "acplause v0.202612.4 (commit ab4ce1d209b78f0db0d3f9d552ea2c9cb03b9688)", shell_output("#{bin}/acplause --version 2>&1")
  end
end
