class Kow < Formula
  include Language::Python::Shebang

  desc "Manage a ko workspace server"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/kow/0.2.1/kow-0.2.1.tar.gz"
  sha256 "88859d6843961fb86ede0f12d9f8c65db7760bbfd85e2af9112551d1d5298b06"
  version "0.2.1"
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
