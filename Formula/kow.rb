class Kow < Formula
  include Language::Python::Shebang

  desc "Manage a ko workspace server"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kow/0.2.0/kow-0.2.0.tar.gz"
  sha256 "177f6965490e22ef30a46897aabd1965923a2fc6a2ed2cf75983eef4d2b21472"
  version "0.2.0"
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
