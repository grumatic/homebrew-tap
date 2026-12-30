# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.5 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.5"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.5/byj-share-0.6.5-macos-arm64"
      sha256 "23334d3c3c4b77f044074a0920440570ccaac7104701e11e24104522f6a2411d"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.5/byj-share-0.6.5-macos-amd64"
      sha256 "342b7ab6f0526d8e17c65db0d65b7780edc0d960c7f6e9e6d0039264a68e7e9f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.5/byj-share-0.6.5-linux-arm64"
      sha256 "bbdacfb7ed0853f626f284b36455f072276fb4d34e2dd43208183b4b9d14913a"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.5/byj-share-0.6.5-linux-amd64"
      sha256 "5545268a250f5b77b19f73087a61af1eef8d4eeb387a61e6e9023e1b2e282468"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.5", shell_output("#{bin}/byj-share version")
  end
end
