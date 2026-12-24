class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://arthurffht.github.io/fastlsp/"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.3.0/fastlsp-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "079c4849703668e17648cc5f45a26b8586f963df4e84380cced04408adfe3847"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.3.0/fastlsp-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "b08970f490a8ad674928be95bcd266ebeb365aa77ccd986c64689f111d27639f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.3.0/fastlsp-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eb493cc4459f4494d931836a71cce448b5b0eb90bab50e8e7f7fab315b15abe4"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.3.0/fastlsp-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7c7d003ed15d734f7c0ced0f5c5558432d167681ee841d705b49513d295d8075"
    end
  end

  def install
    bin.install "fastlsp"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/fastlsp --version")
  end
end
