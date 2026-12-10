class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.3.5"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.3.5/wk_0.3.5_darwin_arm64.tar.gz"
    sha256 "2b94b6d671d592d797354880844b699627c6493bf36d95e621ae71dc9caafe43"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.3.5/wk_0.3.5_darwin_amd64.tar.gz"
    sha256 "f1659122e129d1825a6c3a0593dac591b30d5adc381457e7f1e17d58f4dd30c9"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
