class Acplause < Formula
  desc "ACP v2 agent for OpenAI-compatible APIs"
  homepage "https://github.com/anesthetised/acplause"
  url "https://github.com/anesthetised/acplause/releases/download/v0.202611.1/acplause_v0.202611.1_source.tar.gz"
  version "v0.202611.1"
  sha256 "61d2e425c35295b4c10387069ae828ac99e80e1aba5d93dd6476567e7603b3c5"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = %w[-s -w -X main.buildVersion=v0.202611.1 -X main.buildCommit=671577f8f45e168edd6410cc72b704bcff84b5f8]
    system "go", "build", *std_go_args(ldflags:), "./cmd/acplause"
  end

  test do
    assert_match "acplause v0.202611.1 (commit 671577f8f45e168edd6410cc72b704bcff84b5f8)", shell_output("#{bin}/acplause --version 2>&1")
  end
end
