# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.7 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.7"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.7/byj-share-0.6.7-macos-arm64"
      sha256 "72f1154e841250e49cd0a15f04f8858520c9bc10b2c777e2cf7b8d2adb8e6772"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.7/byj-share-0.6.7-macos-amd64"
      sha256 "5a8a588e76f1686638a5cddd5f4c6dbce676844e4849cf3fe702b12d5ffe9e1d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.7/byj-share-0.6.7-linux-arm64"
      sha256 "97768b8c6baa584b490e27de228fcb5ff1787431a68d15463d3d45f881b67304"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.7/byj-share-0.6.7-linux-amd64"
      sha256 "21fc95d5fcb56f232a8a0c6fce68b9bd01dd907d30a589220ca74429a80ac8d3"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.7", shell_output("#{bin}/byj-share version")
  end
end
