class Koa < Formula
  desc "Agent harness for ko"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/koa/0.8.0/koa-0.8.0.tar.gz"
  sha256 "6533f6993ae9eaa42049818d19bd791b6c2846bd22520a00c76d879e6ee548aa"
  version "0.8.0"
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
