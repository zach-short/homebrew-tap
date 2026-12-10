class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.3.2"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.3.2/wk_0.3.2_darwin_arm64.tar.gz"
    sha256 "4338a1faabd2af0d2d717b7e3784c197924a1fbb27f159b18f645763634eb52e"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.3.2/wk_0.3.2_darwin_amd64.tar.gz"
    sha256 "4ad5c7d4385c136e15d3a66fb22086d2174f57a23d56cd9a2de69404c2babcbf"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
