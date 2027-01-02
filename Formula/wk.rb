class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.9.0"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.9.0/wk_0.9.0_darwin_arm64.tar.gz"
    sha256 "7bac3b192805f571848fe83c29c3d212118eddb0235322b6b184c36cd606f6ab"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.9.0/wk_0.9.0_darwin_amd64.tar.gz"
    sha256 "5726ba02fd40a07d5f36b4c6c76bb27a4d0e1a6556a706c160394954f4b369cf"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
