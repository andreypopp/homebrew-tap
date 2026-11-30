class Kow < Formula
  include Language::Python::Shebang

  desc "Manage a ko workspace server"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kow/0.1.4/kow-0.1.4.tar.gz"
  sha256 "8ccb7c1ba2fcb0a323e4c7b94739ce3056b040cf8390edcbb8a4df9bbb2304ec"
  version "0.1.4"
  depends_on "python"
  depends_on "opentofu"

  def install
    bin.install "kow"
    rewrite_shebang detected_python_shebang, bin/"kow"
  end

  test do
    system bin/"kow", "--help"
  end
end
