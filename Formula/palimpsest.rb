class Palimpsest < Formula
  desc "Local-first, versioned memory for AI agents"
  homepage "https://github.com/anesthetised/palimpsest"
  url "https://github.com/anesthetised/palimpsest/releases/download/v0.1.0/palimpsest-0.1.0.tar.gz"
  sha256 "f98b9a3a11cd96ef34adac7bb59874bef0514a0859200be9f3bef4ab3852dd08"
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
