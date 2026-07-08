class Rotate < Formula
  desc "Replace a secret env variable's value across .env and .mcp.json files"
  homepage "https://github.com/yangsi7/rotate-env"
  url "https://github.com/yangsi7/rotate-env/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "d54a9f5b0cf812fb99a876c38f6c9d1a421d00f9829cce7bb9c7dc75a35aa718"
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
