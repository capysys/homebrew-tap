class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://arthurffht.github.io/fastlsp/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.2.0/fastlsp-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "000c389ce61e5a163b01062c2d3deaeab7b2bcf09e81ee79cb2c54a9a43d3c0b"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.2.0/fastlsp-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "c2f51e4b5bb6884c21deb13373f34054a8bc78d7b1c893407dbb5adb12280d1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.2.0/fastlsp-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "81da727ffab7bca09abad8153925c577516cd794a48cfee420b6a455b10260ea"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.2.0/fastlsp-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e96731f396987d1dba02397cd47a9642980264237a476159ac6ce98e9b7cc3e"
    end
  end

  def install
    bin.install "fastlsp"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/fastlsp --version")
  end
end
