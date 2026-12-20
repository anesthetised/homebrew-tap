class Palimpsest < Formula
  desc "Local-first, versioned memory for AI agents"
  homepage "https://github.com/anesthetised/palimpsest"
  url "https://github.com/anesthetised/palimpsest/releases/download/v0.4.0/palimpsest-0.4.0.tar.gz"
  sha256 "514be2573a050a7b63cb7be65b88c13acbcbae661d5c8ab042303755a7d92446"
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
