# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.4.1 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.4.1"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.4.1/byj-share-0.4.1-macos-arm64"
      sha256 "ffe65027cbc1ba2b2f324690bfa02599aebe8a3d4d80901db6e0456727a79ebe"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.4.1/byj-share-0.4.1-macos-amd64"
      sha256 "0d4f86f7f6c0414d058c056d31561bb139eaaa53bbbac4fe6b528ee7a78c6cbc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.4.1/byj-share-0.4.1-linux-arm64"
      sha256 "50a7db74d076026b46d828d2ddeb8439427f71e4feec2d1ad25b331d61ee47a2"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.4.1/byj-share-0.4.1-linux-amd64"
      sha256 "423493cbdf05fd033e7d18743a0bfae2fbb7a3c2abb1b37702a2fe7bf30c773b"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.4.1", shell_output("#{bin}/byj-share version")
  end
end
