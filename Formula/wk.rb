class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.6.0"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.6.0/wk_0.6.0_darwin_arm64.tar.gz"
    sha256 "c8c5a7747ee73b7e04bc098f5efa9eec478329351a2ad9f1c4c58c3693c692f8"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.6.0/wk_0.6.0_darwin_amd64.tar.gz"
    sha256 "17a74487c0bbd51d6ece3488e2cb8ffd33ddaa80b2686be396e3cb5337cf7226"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
