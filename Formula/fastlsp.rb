class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://capysys.github.io/fastlsp/"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/capysys/fastlsp/releases/download/v0.7.2/fastlsp-v0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "14b557c1daf4ab060bbb4ffa311792d6430523769926dcfdb1241420085b8073"
    end

    on_intel do
      url "https://github.com/capysys/fastlsp/releases/download/v0.7.2/fastlsp-v0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "effe2abc6d3204a75710bf9b3753987f7c28747a0ee45584dcefc433c8cd0531"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/capysys/fastlsp/releases/download/v0.7.2/fastlsp-v0.7.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9d7dcad6d18d81102035b2c2f95f35751840134c53527fc4abfef1dd09a7ee9f"
    end

    on_intel do
      url "https://github.com/capysys/fastlsp/releases/download/v0.7.2/fastlsp-v0.7.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1f61b0e18c8712393390110cdb224a88a38b1fdbc63b8c218da46259841e6878"
    end
  end

  def install
    bin.install "fastlsp"
  end

  test do
    assert_match "0.7.2", shell_output("#{bin}/fastlsp --version")
  end
end
