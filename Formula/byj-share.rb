# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.9 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.9"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.9/byj-share-0.6.9-macos-arm64"
      sha256 "63d825e34d68f250af3670855e05dffe154f55da1f7feb72b3b98fa64d66c03b"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.9/byj-share-0.6.9-macos-amd64"
      sha256 "1a720a67e3de784e27fdea335254f6feb0a91e97d105e456ab24a2c26b353003"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.9/byj-share-0.6.9-linux-arm64"
      sha256 "7a01f904f2a863a079ae38f8c94a6b5652f039f6075ba31791ea9033e1ade43b"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.9/byj-share-0.6.9-linux-amd64"
      sha256 "f7ea9765aa282e150ece5930c9e41db024f3a601dd541b242e12d832c4b08947"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.9", shell_output("#{bin}/byj-share version")
  end
end
