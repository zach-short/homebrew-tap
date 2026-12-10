class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.3.3"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.3.3/wk_0.3.3_darwin_arm64.tar.gz"
    sha256 "c61fe0c847b0943a9634b780f973dd5db6e4c44496311f6ac09c3e3b756b1fc4"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.3.3/wk_0.3.3_darwin_amd64.tar.gz"
    sha256 "dac83d21ece938da4d7cc07a998457014eb987b9354240586de4cf421ce2faa8"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
