class Rotate < Formula
  desc "Replace a secret env variable's value across .env and .mcp.json files"
  homepage "https://github.com/yangsi7/rotate-env"
  url "https://github.com/yangsi7/rotate-env/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "eb94eb1b5eac2cc0d4b2d19e7ed5d0a360e93d1660ca6aa40b1053a43d7cb283"
  license "MIT"

  depends_on "bash"
  depends_on "fd"
  depends_on "jq"

  def install
    bin.install "rotate"
  end

  test do
    assert_match "rotate #{version}", shell_output("#{bin}/rotate --version")
  end
end
