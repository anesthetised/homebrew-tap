class Palimpsest < Formula
  desc "Local-first, versioned memory for AI agents"
  homepage "https://github.com/anesthetised/palimpsest"
  url "https://github.com/anesthetised/palimpsest/releases/download/v0.6.0/palimpsest-0.6.0.tar.gz"
  sha256 "34ff558ff9e9c2de93c2b4f81db0a61d57d6657653a76a25c16a7f725c9f2c55"
  license "AGPL-3.0-only"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(features: "e5")
  end

  test do
    assert_equal "palimpsest #{version}", shell_output("#{bin}/palimpsest --version").strip
    system bin/"palimpsest", "--store", testpath/"store", "init"
    assert_match '"indexed":0', shell_output("#{bin}/palimpsest --store #{testpath}/store reindex --hashed")
  end
end
