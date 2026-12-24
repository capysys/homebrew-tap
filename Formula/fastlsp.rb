class Fastlsp < Formula
  desc "Persistent polyglot LSP daemon and MCP server for coding agents"
  homepage "https://github.com/arthurffht/fastlsp"
  url "https://github.com/arthurffht/fastlsp/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ea1abced7ac341b421f326271ec6b2dcafc2f5ebfc33ae3317782cebea2aeba9"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "fastlsp", shell_output("#{bin}/fastlsp --version")
  end
end
