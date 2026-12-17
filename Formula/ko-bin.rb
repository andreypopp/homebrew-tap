class KoBin < Formula
  desc "Terminal multiplexer CLI and server (prebuilt binaries)"
  homepage "https://github.com/andreypopp/kido"
  version "0.7.7"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.7/ko-0.7.7-darwin-arm64.tar.gz"
      sha256 "bde4414cbd14b289025b39750b7d50981e50e546023cb06bd6f44975babe2079"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.7/ko-0.7.7-linux-arm64.tar.gz"
      sha256 "d75001f9930eb57274c868d80ce01983a4a41527f3791b6d03658f128a46388e"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.7/ko-0.7.7-linux-x86_64.tar.gz"
      sha256 "302898ae9278d988eaa521cb27bdc45fedfa613e76e2411e6c975e5b5526642d"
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
