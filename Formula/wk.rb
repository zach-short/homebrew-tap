class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.2.0/wk_0.2.0_darwin_arm64.tar.gz"
    sha256 "2fbc39fd9aa8e1afd6935fae88668a0cf04ab6e2985cdefef869429ae4e4d22d"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.2.0/wk_0.2.0_darwin_amd64.tar.gz"
    sha256 "feef08c28affbffab536a8e1efe2ca394569993b58c870787e8b6fe9d6259738"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
