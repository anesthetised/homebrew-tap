class Acplause < Formula
  desc "ACP v2 agent for OpenAI-compatible APIs"
  homepage "https://github.com/anesthetised/acplause"
  url "https://github.com/anesthetised/acplause/releases/download/v0.202611.2/acplause_v0.202611.2_source.tar.gz"
  version "v0.202611.2"
  sha256 "4b9e93780f0129df21474953ff7e3b7d83429403afd870efadc8806b494014a9"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = %w[-s -w -X main.buildVersion=v0.202611.2 -X main.buildCommit=114a80e5200f852ff2d2eb77105a842cbfceeca7]
    system "go", "build", *std_go_args(ldflags:), "./cmd/acplause"
  end

  test do
    assert_match "acplause v0.202611.2 (commit 114a80e5200f852ff2d2eb77105a842cbfceeca7)", shell_output("#{bin}/acplause --version 2>&1")
  end
end
