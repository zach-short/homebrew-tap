class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.4.0"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.4.0/wk_0.4.0_darwin_arm64.tar.gz"
    sha256 "b9286a7b9b92fb4623d3cc8801b86ba10d8edf49d01bc86a954ed5bea3628071"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.4.0/wk_0.4.0_darwin_amd64.tar.gz"
    sha256 "605e1ee4b69d51b273262e9af2b36190a33830d71cfbfd24b2a1ff7be1f01161"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
