class Kodiff < Formula
  desc "Review page for a diff, in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kodiff/0.1.3/kodiff-0.1.3.tar.gz"
  sha256 "da8d57bb2cc996d273008672da4b2c2c9beb81e7d1cd8d374fd8cfaab5d1f603"
  version "0.1.3"
  depends_on "node"

  def install
    prefix.install "bin", "share"
  end

  test do
    system bin/"kodiff", "--help"
  end
end
