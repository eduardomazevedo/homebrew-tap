class Aileft < Formula
  desc "Tiny CLI showing weekly and 5h quota % left for codex and agy"
  homepage "https://github.com/eduardomazevedo/aileft"
  url "https://github.com/eduardomazevedo/aileft/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "c8170d82f2278911f916b28c7e74b65668876f5a7437bb37285930a0886ab7d4"
  license "MIT"

  depends_on "openssl@3"

  def install
    system "make", "install", "PREFIX=#{prefix}", "CC=#{ENV.cc}"
  end

  test do
    assert_match "error:", shell_output("#{bin}/aileft 2>&1", 1)
  end
end
