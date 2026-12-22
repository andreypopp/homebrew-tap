class KoBin < Formula
  desc "Terminal multiplexer CLI and server (prebuilt binaries)"
  homepage "https://github.com/andreypopp/kido"
  version "0.7.10"

  on_macos do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.10/ko-0.7.10-darwin-arm64.tar.gz"
      sha256 "57879ad53dcbcf3b070ed29e78c3a7f14b50dab51455ca59274a6e66b32c7275"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.10/ko-0.7.10-linux-arm64.tar.gz"
      sha256 "7ccf77f7731df3ea5a388c560ca0507b6a736da4b29f834b790eb36b9249b22f"
    end
    on_intel do
      url "https://github.com/andreypopp/kido/releases/download/ko/0.7.10/ko-0.7.10-linux-x86_64.tar.gz"
      sha256 "b24d382a29fa04c8d1967d25c25bc65faf80768540ad5f2a6f974cfc729ee401"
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
