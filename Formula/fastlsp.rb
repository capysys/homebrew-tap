class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://arthurffht.github.io/fastlsp/"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.6.0/fastlsp-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ea716fda78cb672365e38d66c959377f40d49946f7f03f47a24f3a365c53350"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.6.0/fastlsp-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "f51bae81c86ddb1fc8512b959bcac6a0be432502a6222f53c51f61d555277821"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.6.0/fastlsp-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "639278a0cc28bdc1ab9d4c894b75ace9da26112128d6bdeb8545cab5dae1e096"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.6.0/fastlsp-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f1111c4ba3f16a28433f32a9d6be9370dd3cb047280a587d6719b1c5fe271c6f"
    end
  end

  def install
    bin.install "fastlsp"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/fastlsp --version")
  end
end
