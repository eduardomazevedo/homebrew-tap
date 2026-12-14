class Aileft < Formula
  desc "Tiny CLI showing weekly and 5h quota % left for codex and agy"
  homepage "https://github.com/eduardomazevedo/aileft"
  url "https://github.com/eduardomazevedo/aileft/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "8f18aef8dd711bc6a09fba53f31fe6d1fb49c5a107993f33f3f7f6ec5e2ea379"
  license "MIT"

  depends_on "openssl@3"

  def install
    system "make", "install", "PREFIX=#{prefix}", "CC=#{ENV.cc}"
  end

  test do
    assert_match "error:", shell_output("#{bin}/aileft 2>&1", 1)
  end
end
