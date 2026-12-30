# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.6 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.6"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.6/byj-share-0.6.6-macos-arm64"
      sha256 "3207c75f2260b6df56dcb39e20560bf7a16056678ed9ee84d5f3358ca2653d50"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.6/byj-share-0.6.6-macos-amd64"
      sha256 "b3738b30a9066eddbedb41a636b3c21a2762d5dca4c7994a6255952220da8346"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.6/byj-share-0.6.6-linux-arm64"
      sha256 "7215bff836e5f930808f770fd7d29b569c90b47114f73b6dfd3280a9e2a9f0fa"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.6/byj-share-0.6.6-linux-amd64"
      sha256 "bdd23dc6a8af8a94aae7ba7f8620a0ca4bba45acf03853c7e0ab7a436eff4376"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.6", shell_output("#{bin}/byj-share version")
  end
end
