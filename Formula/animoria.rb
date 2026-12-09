class Animoria < Formula
  desc "Find unused and duplicate visual assets in app and game projects"
  homepage "https://extensions.sxnnysideproject.com/en/animoria/"
  url "https://github.com/sxnnyside-project/animoria/archive/refs/tags/v2.4.1.tar.gz"
  sha256 "e4d417b194f5f99970aeada8555871a1e053418198e4c4d37b12d9aac0565a58"
  license "MIT"
  head "https://github.com/sxnnyside-project/animoria.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "packages/animoria-core-rust")
  end

  test do
    assert_match "animoria", shell_output("#{bin}/animoria --version")
  end
end
