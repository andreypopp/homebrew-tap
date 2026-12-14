class KoBin < Formula
  desc "Terminal multiplexer CLI and server (prebuilt binaries)"
  homepage "https://github.com/andreypopp/kido"
  version "0.7.5"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.5/ko-0.7.5-darwin-arm64.tar.gz"
      sha256 "0a7079092df1a46fa0dedb4e17ebc42de327baae745229cb72c782344019b43f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.5/ko-0.7.5-linux-arm64.tar.gz"
      sha256 "74325a6713dca9c46e9a4e121a50abd32ec5fe68dc66b6fbb02d99f636b01597"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.5/ko-0.7.5-linux-x86_64.tar.gz"
      sha256 "2f286e6f8eff109916a4803c8395375ef6372fb7e8e0d4b11b3abba322ca768d"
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
