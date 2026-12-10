class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.3.4"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.3.4/wk_0.3.4_darwin_arm64.tar.gz"
    sha256 "d29184b3d689a67685a55c453ee923456a3441d0864dc02308d0906de70707c3"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.3.4/wk_0.3.4_darwin_amd64.tar.gz"
    sha256 "d396a69594f8f2818a3fc96dc5f148f760b38c83bb93e7f8d351e4b889bd6e9a"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
