class Rotate < Formula
  desc "Replace a secret env variable's value across .env and .mcp.json files"
  homepage "https://github.com/yangsi7/rotate-env"
  url "https://github.com/yangsi7/rotate-env/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "3b7112f75ebd5f6aebed44c8fac2a6b18603eed289cea46ac67274602aa6df7b"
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
