class KoBin < Formula
  desc "Terminal multiplexer CLI and server (prebuilt binaries)"
  homepage "https://github.com/andreypopp/kido"
  version "0.7.9"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.9/ko-0.7.9-darwin-arm64.tar.gz"
      sha256 "6d8c53440c0dbe89685a3a72ff1aafeada6622b753071dbb8fff46c25e48a5fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.9/ko-0.7.9-linux-arm64.tar.gz"
      sha256 "24469ac76a1d042b2d910b50807511424a639665a450455c419518f13991d0d1"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.9/ko-0.7.9-linux-x86_64.tar.gz"
      sha256 "28f07d7b7c41e2e6505cb88c70cfb2ad96889cf092d1e3500ec1f474b3542a57"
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
