class Koapp < Formula
  desc "Build and run web apps in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.2.0/koapp-0.2.0-darwin-arm64.tar.gz"
      sha256 "6beb98a59278d6e28a678efc01284b5ea87f17efc19a585bac3d669ef59fac6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.2.0/koapp-0.2.0-linux-arm64.tar.gz"
      sha256 "5c93a8eea5c4a90e2c259cd91942ed0e203efde4617c285445339970b1bece33"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.2.0/koapp-0.2.0-linux-x86_64.tar.gz"
      sha256 "09815f7fcb61659f22b7b7969b72fefd99c501287c8d9516445a6cce6598442a"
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
