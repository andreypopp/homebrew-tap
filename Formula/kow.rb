class Kow < Formula
  include Language::Python::Shebang

  desc "Manage a ko workspace server"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kow/0.1.5/kow-0.1.5.tar.gz"
  sha256 "5d2976df17a9c48cb60b68f7898a8b9c46da80bec71a8ad8e1921289448b1b1a"
  version "0.1.5"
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
