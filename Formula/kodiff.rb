class Kodiff < Formula
  desc "Review page for a diff, in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kodiff/0.1.5/kodiff-0.1.5.tar.gz"
  sha256 "1265dc70c224e81de6258a1c7110a1da3c8c740046f47aed75c6f312a8c6d9b1"
  version "0.1.5"
  depends_on "node"

  def install
    prefix.install "bin", "share"
  end

  test do
    system bin/"kodiff", "--help"
  end
end
