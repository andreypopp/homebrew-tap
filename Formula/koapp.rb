class Koapp < Formula
  desc "Build and run web apps in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.1.2/koapp-0.1.2-darwin-arm64.tar.gz"
      sha256 "ee3c98751ae4272a543dcf16db8ad653192c2d169d552ff8ef91bda69f8ad935"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.1.2/koapp-0.1.2-linux-arm64.tar.gz"
      sha256 "ce2ee01583f4d601c34f403639c0ae137837ffbe9fec9178a6c3e5fe18cc3d38"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.1.2/koapp-0.1.2-linux-x86_64.tar.gz"
      sha256 "6b762a96d4b7d1ff2ad423131b9d27384b3ae66c8cef1bc1f8202a82f1b402f3"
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
