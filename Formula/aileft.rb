class Aileft < Formula
  desc "Tiny CLI showing weekly and 5h quota % left for codex and agy"
  homepage "https://github.com/eduardomazevedo/aileft"
  url "https://github.com/eduardomazevedo/aileft/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "c19ec8aca61950997e97b61bba8a40aae48722d1a25ab0a33ce05ee6940b0f53"
  license "MIT"

  depends_on "openssl@3"

  def install
    system "make", "install", "PREFIX=#{prefix}", "CC=#{ENV.cc}"
  end

  test do
    assert_match "error:", shell_output("#{bin}/aileft 2>&1", 1)
  end
end
