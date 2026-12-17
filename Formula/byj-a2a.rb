# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.0 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.0/byj-a2a-0.6.0-macos-arm64"
      sha256 "bcc92b5327b98673ff481e9c8f7b5724ed5274a3bd28d3cce0ec45366a246bbc"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.0/byj-a2a-0.6.0-macos-amd64"
      sha256 "d7fdc51c583bd77109bc58d8f9c5639c3618551827de14816a71c1cc7e0a303c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.0/byj-a2a-0.6.0-linux-arm64"
      sha256 "8f810c5fb80cbc10e26043dd644daa589e417bea79ed6cdb9c0ab6609934524e"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.0/byj-a2a-0.6.0-linux-amd64"
      sha256 "86db277f5ef6c287b0846c00bd2f5eeb5abd3a5fbd9173cb1688574aae14078e"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.0", shell_output("#{bin}/byj-a2a version")
  end
end
