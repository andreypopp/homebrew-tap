class Koa < Formula
  desc "Agent harness for ko"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/koa/0.8.2/koa-0.8.2.tar.gz"
  sha256 "edd9cfd898652b0db5e4e9ccfad0116e3c6b87b2f0628060b7473b38de77bbd3"
  version "0.8.2"
  depends_on "node"

  def install
    prefix.install "bin", "share", "node_modules"
  end

  def caveats
    <<~EOS
      koa runs in a pane of ko, from Kido.app or the ko or ko-bin formula.
    EOS
  end

  test do
    system bin/"koa", "--help"
  end
end
