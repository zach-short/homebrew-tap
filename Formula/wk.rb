class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.3.0"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.3.0/wk_0.3.0_darwin_arm64.tar.gz"
    sha256 "37e544686d47aaf3b3d64b35cbd5bb900217d92c006cb67827963319f8bbba75"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.3.0/wk_0.3.0_darwin_amd64.tar.gz"
    sha256 "a843bc43fc2166aaea360f70cd0a3090e4c85b153fe4d528e513f13f6c7be4c9"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
