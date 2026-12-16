class Aileft < Formula
  desc "Show Claude, Codex, and Antigravity quota and reset times"
  homepage "https://github.com/eduardomazevedo/aileft"
  url "https://github.com/eduardomazevedo/aileft/archive/refs/tags/v0.1.7.tar.gz"
  sha256 "2139b81a6a96f6920a04081371f906b0f00a59e102d2056af21c2c03bfc47cd2"
  license "MIT"

  depends_on "openssl@3"

  def install
    system "make", "install", "PREFIX=#{prefix}", "CC=#{ENV.cc}"
  end

  test do
    ENV["HOME"] = testpath.to_s
    ENV["CODEX_HOME"] = testpath.to_s
    ENV["PATH"] = testpath.to_s
    assert_match "error:", shell_output("#{bin}/aileft 2>&1", 1)

    (testpath/"agy").write <<~EOS
      #!/bin/sh
      printf '%s\\n' '{"groups":[{"name":"Gemini","buckets":[{"window":"5h","remainingFraction":0.75}]}]}'
    EOS
    (testpath/"agy").chmod 0755
    assert_match(/agy .*75%/, shell_output("#{bin}/aileft"))
  end
end
