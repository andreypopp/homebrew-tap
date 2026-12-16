class Kodiff < Formula
  desc "Review page for a diff, in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kodiff/0.1.1/kodiff-0.1.1.tar.gz"
  sha256 "c8fc12fa77c6b3f14b990013d8b04fb56f1f8c02bd8f5d973d0d3712d4d9946f"
  version "0.1.1"
  depends_on "node"

  def install
    prefix.install "bin", "share"
  end

  test do
    system bin/"kodiff", "--help"
  end
end
