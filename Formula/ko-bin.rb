class KoBin < Formula
  desc "Terminal multiplexer CLI and server (prebuilt binaries)"
  homepage "https://github.com/andreypopp/kido"
  version "0.7.3"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.3/ko-0.7.3-darwin-arm64.tar.gz"
      sha256 "7513078dddcdc6cdc1a403deab25e7f52d0966bf60b286090723e4e81301e6f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.3/ko-0.7.3-linux-arm64.tar.gz"
      sha256 "8843a4512ce6342176abb0596c57a8d16210f2faadd4d325c87e1fd8685f1fdf"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.3/ko-0.7.3-linux-x86_64.tar.gz"
      sha256 "fdaa431bb8e693c4e13f7ea2662178d019c3a8057db3a10cc001efffbad4d601"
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
