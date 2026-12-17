# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.0 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.0/byj-share-0.6.0-macos-arm64"
      sha256 "34cb004053d9c666ef81832b4410bf2a54f98ad93405317cd18c21b86716990b"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.0/byj-share-0.6.0-macos-amd64"
      sha256 "09470f484306e7352c4f88999aea92ad9222bb58a89978a5764f9c2c233d2e93"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.0/byj-share-0.6.0-linux-arm64"
      sha256 "9e250636025f9577486839855f7c738fe7b4d91f2faee34df90faaafe0503f12"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.0/byj-share-0.6.0-linux-amd64"
      sha256 "acdcbb3a0b0f4c23c3f344b34827ca423a73b3ab2010bb13557363ca45943abc"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.0", shell_output("#{bin}/byj-share version")
  end
end
