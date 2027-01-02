# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.11 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.11"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.11/byj-share-0.6.11-macos-arm64"
      sha256 "38f4040fa319a1b83891f3cd4ead34052d6e092d27882e44f3e1458755c967d8"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.11/byj-share-0.6.11-macos-amd64"
      sha256 "181e784047de7146b5a5a18e0eb0eede04d51f08a81af5d06f379fcd082c7151"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.11/byj-share-0.6.11-linux-arm64"
      sha256 "4e6122c30346fee9e95ad89fe6b96cf7adf41c1f2c793728e20ce4ca722ec1ed"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.11/byj-share-0.6.11-linux-amd64"
      sha256 "765dd29bf53bc37490d63132c45ecf2a082ffbf406ed492b2591ca95224f0ede"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.11", shell_output("#{bin}/byj-share version")
  end
end
