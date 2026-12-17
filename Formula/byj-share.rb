# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.2 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.2"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.2/byj-share-0.6.2-macos-arm64"
      sha256 "7adc5014dbcd42bc2f640597547efb109763bbdf9940d0859f50eaf6fd4ebc8e"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.2/byj-share-0.6.2-macos-amd64"
      sha256 "a339e3fa2b17298ea2b9c33c54d50a09abf584bce190d479c3b1d4c53889d64f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.2/byj-share-0.6.2-linux-arm64"
      sha256 "5ab44c66d7129b048acfefdd9f1fe1a7a8c78e768b17b0774d42e11723b2bbdc"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.2/byj-share-0.6.2-linux-amd64"
      sha256 "748155ea062162340ba6c864aea2a8c03edb53cfb3d114daa3d6612ff338b9ad"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.2", shell_output("#{bin}/byj-share version")
  end
end
