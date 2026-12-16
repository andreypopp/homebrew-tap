class KoBin < Formula
  desc "Terminal multiplexer CLI and server (prebuilt binaries)"
  homepage "https://github.com/andreypopp/kido"
  version "0.7.6"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.6/ko-0.7.6-darwin-arm64.tar.gz"
      sha256 "8c5b268051f3d34f0d921dcb0549872020b3770afd9a5c2a34c64b6dd2958119"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.6/ko-0.7.6-linux-arm64.tar.gz"
      sha256 "6067f49166776a4db18b276676f108d0a284640897c63453a82040f187a9ca46"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.6/ko-0.7.6-linux-x86_64.tar.gz"
      sha256 "8195253a1662548057bb6e49ccf4db9f732bf68b125ccba66b219642c8b29a70"
    end
  end

  conflicts_with "ko", because: "both install the ko executables"

  def install
    prefix.install "bin", "share"
  end

  def caveats
    <<~EOS
      Install koa separately with brew install andreypopp/tap/koa.
    EOS
  end

  test do
    assert_equal "1.0", JSON.parse(shell_output("#{bin}/ko version")).fetch("protocol")
    system bin/"ko", "--help"
  end
end
