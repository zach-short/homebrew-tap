class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.5.1"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.5.1/wk_0.5.1_darwin_arm64.tar.gz"
    sha256 "e74fcf2c1da0c3813ebfe2c7d7ce342f027b6c56cc20374e7caf0da8e2a163d9"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.5.1/wk_0.5.1_darwin_amd64.tar.gz"
    sha256 "39f481742f71ed485e3acae0a9dbbc2b07dbdd16f8a9f8fd95161e6f89d52da3"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
