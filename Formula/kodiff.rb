class Kodiff < Formula
  desc "Review page for a diff, in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kodiff/0.1.6/kodiff-0.1.6.tar.gz"
  sha256 "d45955dd47f614139f7adfe9234e4c565ff5092af359a9f96a43384cc1cafeef"
  version "0.1.6"
  depends_on "node"

  def install
    prefix.install "bin", "share"
  end

  test do
    system bin/"kodiff", "--help"
  end
end
