# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.1 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.1"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.1/byj-share-0.6.1-macos-arm64"
      sha256 "3622cd90777e9065660e1948e4fb4cbf200b33b514307035b5be6b2ac17f7781"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.1/byj-share-0.6.1-macos-amd64"
      sha256 "87fc28c0dc3e3ba4da3fa06817462016b081d4cbd03bf17766fba2bbe4c29a7c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.1/byj-share-0.6.1-linux-arm64"
      sha256 "66808850a9cd55558ffecef1f1324ff093e786adef13974b129db6385ecbab48"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.1/byj-share-0.6.1-linux-amd64"
      sha256 "766efe27c4385ce1d9637194cc13c00c0c2f36a84bde375a3f6fa1a6fd2a626a"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.1", shell_output("#{bin}/byj-share version")
  end
end
