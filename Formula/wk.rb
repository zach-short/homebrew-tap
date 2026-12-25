class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.5.0"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.5.0/wk_0.5.0_darwin_arm64.tar.gz"
    sha256 "989cb4337fcf108e18f1840cdd946c9a6a5f5ce35b8bd01c473294353964e3cf"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.5.0/wk_0.5.0_darwin_amd64.tar.gz"
    sha256 "8617297d816e8eba2de649297543efcd7feea24f141e29da9f9a505db8bbe89e"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
