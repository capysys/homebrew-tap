class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://capysys.github.io/fastlsp/"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/capysys/fastlsp/releases/download/v0.7.1/fastlsp-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "7b698e02fa241991687f80a358851da8f01ac3783be05fd75eae37d64eef83cb"
    end

    on_intel do
      url "https://github.com/capysys/fastlsp/releases/download/v0.7.1/fastlsp-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "8f238a59e48be81acb75ac10c6904f9dd4a8d0f3959e1372dc469d282b4855ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/capysys/fastlsp/releases/download/v0.7.1/fastlsp-v0.7.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "89b9a1b10f599a9b967f047fa2ca3058f24b19b2e02843f3bb2630b0ee64fe6f"
    end

    on_intel do
      url "https://github.com/capysys/fastlsp/releases/download/v0.7.1/fastlsp-v0.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba624284c77471f12cfaae46bb0e4053ee7d4b462bd1a9b38d3fc09b4c303728"
    end
  end

  def install
    bin.install "fastlsp"
  end

  test do
    assert_match "0.7.1", shell_output("#{bin}/fastlsp --version")
  end
end
