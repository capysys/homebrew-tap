class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://arthurffht.github.io/fastlsp/"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.2.1/fastlsp-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "1f4844237454392bfb2a6165cf2d236e1a61a489d690a59e7e990845db11758c"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.2.1/fastlsp-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "14abcd81bb0a3cd5f9e99b42123a121f2009b60c4cf6ae024a3475931980337b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.2.1/fastlsp-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "95d74c4aacf5e6b863a5238f59c008a9750c33e0d57c7f2625e3d54256bcc41c"
    end

    on_intel do
      url "https://github.com/arthurffht/fastlsp/releases/download/v0.2.1/fastlsp-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5a0a1c95a8b250804ba4411fa4709a4742a8277b593508ca96b6a3f0be0210cf"
    end
  end

  def install
    bin.install "fastlsp"
  end

  test do
    assert_match "0.2.1", shell_output("#{bin}/fastlsp --version")
  end
end
