class Acplause < Formula
  desc "ACP v2 agent for OpenAI-compatible APIs"
  homepage "https://github.com/anesthetised/acplause"
  url "https://github.com/anesthetised/acplause/releases/download/v0.202612.1/acplause_v0.202612.1_source.tar.gz"
  version "v0.202612.1"
  sha256 "3bb99e6a64509d99a89bb7f45f95b692572c717155ff23c79c82d0ca6cd2bafc"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = %w[-s -w -X main.buildVersion=v0.202612.1 -X main.buildCommit=4ac3ee986ca777dec0ac1a9a587216cd67c05295]
    system "go", "build", *std_go_args(ldflags:), "./cmd/acplause"
  end

  test do
    assert_match "acplause v0.202612.1 (commit 4ac3ee986ca777dec0ac1a9a587216cd67c05295)", shell_output("#{bin}/acplause --version 2>&1")
  end
end
