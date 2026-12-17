# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.5.0 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.5.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.5.0/byj-share-0.5.0-macos-arm64"
      sha256 "76c2dab1693bb6d94cae0243b0d9eeda33b7c8d7eea1e8a12692c4e117c80e10"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.5.0/byj-share-0.5.0-macos-amd64"
      sha256 "8cc2547d7ad34cccfd505a4b43f8bd8e7c8f29eab4f79152bef723ba5059b488"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.5.0/byj-share-0.5.0-linux-arm64"
      sha256 "4a6d021d25eeb05346cd335e60e7f9e800cc8cfe2c7cc7c60cd2db16d11b66db"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.5.0/byj-share-0.5.0-linux-amd64"
      sha256 "b8febebce594daf2af0eb5dd899182d74345709163ff99411a310964e82c27e6"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.5.0", shell_output("#{bin}/byj-share version")
  end
end
