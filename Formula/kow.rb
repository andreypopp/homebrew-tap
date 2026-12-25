class Kow < Formula
  include Language::Python::Shebang

  desc "Manage a ko workspace server"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kow/0.1.8/kow-0.1.8.tar.gz"
  sha256 "df943bfd87b02a8e3d11f59da2ab780f5a6787fbdc0ed94d80d0efa8cfef9ccd"
  version "0.1.8"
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
