class KoBin < Formula
  desc "Terminal multiplexer CLI and server (prebuilt binaries)"
  homepage "https://github.com/andreypopp/kido"
  version "0.7.4"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.4/ko-0.7.4-darwin-arm64.tar.gz"
      sha256 "32ea6c108d1ba68f5e93572fa814baa23082eb119faeab0fec86fd07dcc0711e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.4/ko-0.7.4-linux-arm64.tar.gz"
      sha256 "c6a9e349636f9fcbfc85b642afa5a566a48b9bc65564fbce68757a04595f6381"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.4/ko-0.7.4-linux-x86_64.tar.gz"
      sha256 "308c8996d442dbaef2227a8ac59ee3745e0548dd37bde457e37e2f2fc8adbf09"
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
