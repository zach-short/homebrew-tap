class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.1.12"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.1.12/wk_0.1.12_darwin_arm64.tar.gz"
    sha256 "5e9aaf79c200877adb6ff9abf75aea13069befd95ecc457510b4ceb57c416ca3"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.1.12/wk_0.1.12_darwin_amd64.tar.gz"
    sha256 "c879a4babca8e24a8cff4f258eaeb6e7cf24d92bfd38d4ac697567280faef985"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
