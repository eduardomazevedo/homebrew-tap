class Aileft < Formula
  desc "Tiny CLI showing weekly and 5h quota % left for codex and agy"
  homepage "https://github.com/eduardomazevedo/aileft"
  url "https://github.com/eduardomazevedo/aileft/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "d1393bb093ebd1ca6ececba470a513b76590b3503462176296a6e9d00b76ff2b"
  license "MIT"

  depends_on "openssl@3"

  def install
    system "make", "install", "PREFIX=#{prefix}", "CC=#{ENV.cc}"
  end

  test do
    assert_match "error:", shell_output("#{bin}/aileft 2>&1", 1)
  end
end
