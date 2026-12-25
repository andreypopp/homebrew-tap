class KoBin < Formula
  desc "Terminal multiplexer CLI and server (prebuilt binaries)"
  homepage "https://github.com/andreypopp/kido"
  version "0.7.11"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.11/ko-0.7.11-darwin-arm64.tar.gz"
      sha256 "d18194fabd6b84596f5bf9aa4512fe82d4f52baba0504271d7f14b2cedc39bb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.11/ko-0.7.11-linux-arm64.tar.gz"
      sha256 "5152fc5c9aa3ebe80be2507a5e7fde240c4c861b925ea8448747bb58143e869d"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.11/ko-0.7.11-linux-x86_64.tar.gz"
      sha256 "c64a425f8e844d44210a07281d51c63a42de6685dddf9421b91aef44672eaa87"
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
