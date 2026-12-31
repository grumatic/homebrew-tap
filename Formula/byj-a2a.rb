# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.8 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.8"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.8/byj-a2a-0.6.8-macos-arm64"
      sha256 "3907aa9b53951036e38493d850b2133184d2d15c6e91fefa6bcbc92ca2d7b330"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.8/byj-a2a-0.6.8-macos-amd64"
      sha256 "4e3b32338fc7a17a7b41ca6a47c15145c4ecc278b9289781482d32b0c4928248"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.8/byj-a2a-0.6.8-linux-arm64"
      sha256 "e3351094c4beac7a1bb359ae35417e3c9c4a269a999e052e3b0e9eb56b7810fc"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.8/byj-a2a-0.6.8-linux-amd64"
      sha256 "3852fa75376acb1bbcc151f323dc192c936a082ee442e69ded8c2cd36f706fdc"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.8", shell_output("#{bin}/byj-a2a version")
  end
end
