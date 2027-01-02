class Koapp < Formula
  desc "Build and run web apps in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.3.0/koapp-0.3.0-darwin-arm64.tar.gz"
      sha256 "73443733b5643cc7c38da88b8fe751807760861e584c6f2ac158f043a2189ee4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.3.0/koapp-0.3.0-linux-arm64.tar.gz"
      sha256 "267f4fe08ce6e2593530b04a9a631c2c6040730d132bd1a4ac84d67e44a95ab1"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.3.0/koapp-0.3.0-linux-x86_64.tar.gz"
      sha256 "8b177bb11abeb6c68eb12484cf4df770a163c9026cc0da3d99685774aee9b7ec"
    end
  end

  depends_on "node"

  def install
    prefix.install "bin", "share"
  end

  def caveats
    <<~EOS
      koapp dashboard runs in a pane of ko, from Kido.app or the ko or ko-bin formula.
    EOS
  end

  test do
    system bin/"koapp", "--version"
    assert_match "usage: koapp-broker", shell_output("#{share}/koapp/app/bin/koapp-broker 2>&1", 124)
  end
end
