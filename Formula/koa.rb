class Koa < Formula
  desc "Agent harness for ko"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/koa/0.9.0/koa-0.9.0.tar.gz"
  sha256 "97413b6593961a09ec4c67622aa507c473fc7920ea8ae7d9a609e6c9c85f9568"
  version "0.9.0"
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
