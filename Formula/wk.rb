class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.7.0"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.7.0/wk_0.7.0_darwin_arm64.tar.gz"
    sha256 "eee22f3af694fa0ae9a6c82c673ff0442803526843ef7f17e3144e5f0323c618"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.7.0/wk_0.7.0_darwin_amd64.tar.gz"
    sha256 "458e0c209e50648814cc1d948ddfca03e4dad80776bffc51821ef892d8db6dc0"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
