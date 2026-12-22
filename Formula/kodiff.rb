class Kodiff < Formula
  desc "Review page for a diff, in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kodiff/0.1.4/kodiff-0.1.4.tar.gz"
  sha256 "0c2da61f27923f8ea8326d4b0cead41c4ed8888a1760066ab7ef416e29556862"
  version "0.1.4"
  depends_on "node"

  def install
    prefix.install "bin", "share"
  end

  test do
    system bin/"kodiff", "--help"
  end
end
