class Palimpsest < Formula
  desc "Local-first, versioned memory for AI agents"
  homepage "https://github.com/anesthetised/palimpsest"
  url "https://github.com/anesthetised/palimpsest/releases/download/v0.7.0/palimpsest-0.7.0.tar.gz"
  sha256 "6c6d7910f7a8c174025652be87fba73fc5218a5a59299bf266560bc7052db3c2"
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
