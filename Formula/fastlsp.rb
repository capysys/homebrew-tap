class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://arthurffht.github.io/fastlsp/"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.7.0/fastlsp-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "f4ce9976c46de59da835f0cf4d98baca5ceaaec7811cd4a1aea40dc6f660adb4"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.7.0/fastlsp-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "22d875990319bb01f8efc7cd612e7ba8cb1ecb34015dea1862a7a13a4f178cec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.7.0/fastlsp-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "47f576355125a7c9e8313c151dbdc8bf2bcf0160d84e6f006ca8b8f2ae4276f2"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.7.0/fastlsp-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb10f056559105fd83fd61f1217cece96446bae20717e39970b369ef29a1e650"
    end
  end

  def install
    bin.install "fastlsp"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/fastlsp --version")
  end
end
