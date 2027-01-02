# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.10 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.10"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.10/byj-share-0.6.10-macos-arm64"
      sha256 "9d57564b65f648a17a62979bef0b439819f5df51e8f0d08bf0addf57b6f68afa"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.10/byj-share-0.6.10-macos-amd64"
      sha256 "53921cfa449bb7a7f245949d740de2cd0af06d9cddef9038a851d8e389100974"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.10/byj-share-0.6.10-linux-arm64"
      sha256 "69b5ae8f52ad57500992dbd6c08e0ed108348fb01d02a29641dbee9acf0996ff"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.10/byj-share-0.6.10-linux-amd64"
      sha256 "e8381ef53f68081c4556d1d0f0f5f95eb47d7e37d9449d3f08a7a6772f46769f"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.10", shell_output("#{bin}/byj-share version")
  end
end
