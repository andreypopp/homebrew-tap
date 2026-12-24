class Koapp < Formula
  desc "Build and run web apps in a ko pane"
  homepage "https://github.com/andreypopp/kido"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.1.0/koapp-0.1.0-darwin-arm64.tar.gz"
      sha256 "45f14a53ebd775d7439c439a347d707e8ff1c5dbe5da6475795a7058f24d02b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.1.0/koapp-0.1.0-linux-arm64.tar.gz"
      sha256 "404a22ddbbc4868c3c22ea0c937c78004a5570fd8e5180e4d251421f66d018b4"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/koapp/0.1.0/koapp-0.1.0-linux-x86_64.tar.gz"
      sha256 "a0cd29a68f20668be8c6eaef71dd79fab500b2dc5a78a447d4cdf2e12ce2e1eb"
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
