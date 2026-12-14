class Kodiff < Formula
  desc "Review page for a diff, in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kodiff/0.1.0/kodiff-0.1.0.tar.gz"
  sha256 "f8be7cf773a89a43935f1cb1a10c2d6586cbca8b0a10762e9d2f3edff57fbc98"
  version "0.1.0"
  depends_on "node"

  def install
    prefix.install "bin", "share"
  end

  test do
    system bin/"kodiff", "--help"
  end
end
