class Acplause < Formula
  desc "ACP v2 agent for OpenAI-compatible APIs"
  homepage "https://github.com/anesthetised/acplause"
  url "https://github.com/anesthetised/acplause/releases/download/v0.202612.3/acplause_v0.202612.3_source.tar.gz"
  version "v0.202612.3"
  sha256 "3af19b0335624983830e1d03a5380f42062c40fc9feb03d1afcec9a2a3fef1e2"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = %w[-s -w -X main.buildVersion=v0.202612.3 -X main.buildCommit=a1e3eedf6f968958d15920a47bfb42cac0fff657]
    system "go", "build", *std_go_args(ldflags:), "./cmd/acplause"
  end

  test do
    assert_match "acplause v0.202612.3 (commit a1e3eedf6f968958d15920a47bfb42cac0fff657)", shell_output("#{bin}/acplause --version 2>&1")
  end
end
