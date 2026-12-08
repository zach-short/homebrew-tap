class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.3.1"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.3.1/wk_0.3.1_darwin_arm64.tar.gz"
    sha256 "649592345439f2b2d51bcbd541b658f95b153d71157c27f4de8fc73a8828bd70"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.3.1/wk_0.3.1_darwin_amd64.tar.gz"
    sha256 "6c99f5ec3c73f0d18a76c75cdaa61a6fce27339a2b336ecf79c4cea2531d873a"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
