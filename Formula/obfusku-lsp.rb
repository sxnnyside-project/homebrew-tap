class ObfuskuLsp < Formula
  desc "Language Server Protocol server for the Obfusku programming language"
  homepage "https://extensions.sxnnysideproject.com/en/obfusku/"
  url "https://github.com/core-red-project/obfusku/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "401d2c7ffe320281b6eb7341a613fe667e81af06a07245c8329cb7c282fc342d"
  license "MIT"
  head "https://github.com/core-red-project/obfusku.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/obfusku-lsp")
  end

  test do
    assert_match "obfusku-lsp", shell_output("#{bin}/obfusku-lsp --version 2>&1")
  end
end
