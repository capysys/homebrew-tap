class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://arthurffht.github.io/fastlsp/"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.4.0/fastlsp-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "7f307c5579e0f824f31a70a0f4616f84b7f0cc704611d9a584a72dec72f4e058"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.4.0/fastlsp-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "8a90d83eaf1aac4689a5b1bd9d90ef2700330c7189d3ef9674aafa8f0f567857"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.4.0/fastlsp-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb099a7f6d161c0a42c8705e1e797db6ef4ed610c461dabef150a2f647d1235f"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.4.0/fastlsp-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c8ca9bb5f10bf03d1f22516a839aff40ce8aee534bd740120f058a27cca3b9f9"
    end
  end

  def install
    bin.install "fastlsp"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/fastlsp --version")
  end
end
