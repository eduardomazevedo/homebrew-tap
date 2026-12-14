class Aileft < Formula
  desc "Tiny CLI showing weekly and 5h quota % left for codex and agy"
  homepage "https://github.com/eduardomazevedo/aileft"
  url "https://github.com/eduardomazevedo/aileft/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a692f77b12a2e3a44454fb152f99ccba76554a44f4ecf8a6453a480b4310cb80"
  license "MIT"

  depends_on "openssl@3"

  def install
    system "make", "install", "PREFIX=#{prefix}", "CC=#{ENV.cc}"
  end

  test do
    assert_match "error:", shell_output("#{bin}/aileft 2>&1", 1)
  end
end
