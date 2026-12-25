class Koapp < Formula
  desc "Build and run web apps in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.1.1/koapp-0.1.1-darwin-arm64.tar.gz"
      sha256 "92dc6f4eb947542e85ac890d6e17e5a49d0a9887a0d730ac8a64025c625b1a51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.1.1/koapp-0.1.1-linux-arm64.tar.gz"
      sha256 "f97e94cbad237a1718c94205b2744a0e77516832772aed78a93a08bf4da8e7f3"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.1.1/koapp-0.1.1-linux-x86_64.tar.gz"
      sha256 "9ed5fd0901046d7f10bdb45466de49d4d45b43bb9a62107f3d365c177cdee55b"
    end
  end

  depends_on "node"

  def install
    prefix.install "bin", "share"
  end

  test do
    system bin/"koapp", "--version"
  end
end
