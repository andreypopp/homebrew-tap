class KoBin < Formula
  desc "Terminal multiplexer CLI and server (prebuilt binaries)"
  homepage "https://github.com/andreypopp/kido"
  version "0.7.8"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.8/ko-0.7.8-darwin-arm64.tar.gz"
      sha256 "830da8642a573df3c9eb2a9454edae60e0d1f1b221b31c62c57e23e79b66cb09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.8/ko-0.7.8-linux-arm64.tar.gz"
      sha256 "02f8eccaf71aea82853b09969ac1d38bd6fb0c23df64c58d94bf6e7eec873d62"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.8/ko-0.7.8-linux-x86_64.tar.gz"
      sha256 "482803118b74b55acb3df20e3084797feff8bae2acbc55e927bf0842a4f4ce33"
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
