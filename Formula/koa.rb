class Koa < Formula
  desc "Agent harness for ko"
  homepage "https://github.com/andreypopp/kido"
  url "https://github.com/andreypopp/kido/releases/download/koa/0.10.0/koa-0.10.0.tar.gz"
  sha256 "43fedfb3b0567f4aeebe2dd3444753051e4ff1045e8051528191ffa468c046a5"
  version "0.10.0"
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
