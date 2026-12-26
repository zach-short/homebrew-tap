class Wk < Formula
  desc "Warm git worktrees for parallel agents, and cleanup of finished ones"
  homepage "https://github.com/zach-short/wk"
  version "0.8.0"

  depends_on :macos

  on_arm do
    url "https://github.com/zach-short/wk/releases/download/v0.8.0/wk_0.8.0_darwin_arm64.tar.gz"
    sha256 "a57c5e5f8582cbb34d3e6f7b92ba7e3a76cc98216fd5056ec562923c18eef3cf"
  end
  on_intel do
    url "https://github.com/zach-short/wk/releases/download/v0.8.0/wk_0.8.0_darwin_amd64.tar.gz"
    sha256 "dca8feadabf815414352dab7a560f02764f839da128b16be055223cef1ed84ea"
  end

  def install
    bin.install "wk"
  end

  test do
    assert_match "wk #{version}", shell_output("#{bin}/wk version")
  end
end
