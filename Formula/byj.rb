# Written by byj's dev/brew-formula.sh from grumatic/homebrew-tap's v0.3.25 release — regenerate it, do not edit.
class Byj < Formula
  desc "brainyard's agent runtime on jolt"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.3.25"

  on_macos do
    depends_on "openssl@3"
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.25/byj-0.3.25-macos-arm64"
      sha256 "8e45cb0bb08d823256e70476efbf2d0c3511f68eb5105177d59d05c69d3b37ce"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.25/byj-0.3.25-macos-amd64"
      sha256 "1e41817e21d30443fa0a78b630af30bb5e5485e230eb0a9f78fe7c112a5fac8a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.25/byj-0.3.25-linux-arm64"
      sha256 "9826ef5affee0bbb3e36685eae3f1ae7f30d45ce817261c44be35385077026f2"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.25/byj-0.3.25-linux-amd64"
      sha256 "d3015f1d0ce4fdb17feaccc2614f0c9f51a443932a71cfa9b6c54a6f49423798"
    end
  end

  def install
    bin.install Dir["*"].first => "byj"
  end

  test do
    assert_match "byj v0.3.25 ", shell_output("#{bin}/byj --version")
  end
end
