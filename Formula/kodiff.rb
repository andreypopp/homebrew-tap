class Kodiff < Formula
  desc "Review page for a diff, in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kodiff/0.1.2/kodiff-0.1.2.tar.gz"
  sha256 "72291f7e5b9faede08152f31ab2fdf8205141d12d1e1277a348005166167ee55"
  version "0.1.2"
  depends_on "node"

  def install
    prefix.install "bin", "share"
  end

  test do
    system bin/"kodiff", "--help"
  end
end
