# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.3 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.3"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.3/byj-share-0.6.3-macos-arm64"
      sha256 "4e5a762bd526b264ee56e9a1822ef0db6d2dd646f19fff6f8b52eef187ee6574"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.3/byj-share-0.6.3-macos-amd64"
      sha256 "56a0322f73cba38a221e4a32624ed1d4362a61a84509b39674a9321865b77f29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.3/byj-share-0.6.3-linux-arm64"
      sha256 "2cdfd11ae81bc77349a9af74e830461e87ee664a5ec5384fdbbd507fadb7b0d3"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.3/byj-share-0.6.3-linux-amd64"
      sha256 "17aee6a3c84b3fcea3a71fb3cb0d740c11e967582545ed6908d52b18bc2cd632"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.3", shell_output("#{bin}/byj-share version")
  end
end
