class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://arthurffht.github.io/fastlsp/"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.5.0/fastlsp-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "97745c34a4a4584314da810f09a033b9fa30d32bcfa8a7e765e26640cdfd9826"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.5.0/fastlsp-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "81b82bbf9bcb0b9ae14131958b09b8889420dd29bf6cceff7d9ac64301c5ccb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.5.0/fastlsp-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "38ce34edf2dc5b906ed6ee1c81c8f4684e01f82833757c37db1572f1fe109051"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.5.0/fastlsp-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b88642ecbebb81fe8e5fd72d22bd42690334d5334742019576571eee76f069ce"
    end
  end

  def install
    bin.install "fastlsp"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/fastlsp --version")
  end
end
