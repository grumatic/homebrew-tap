# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.11 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.11"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.11/byj-a2a-0.6.11-macos-arm64"
      sha256 "f2c554b345da49aaff326ffcbd46a7976a63706c71a479e8417e8e570fe4782f"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.11/byj-a2a-0.6.11-macos-amd64"
      sha256 "21aaa4a928acee0dbe94839761cdc264e149fc0372bb8f76bd33f5ef4d506046"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.11/byj-a2a-0.6.11-linux-arm64"
      sha256 "9e8c2eb89c55424031123b2b0bfdb163960e37e63a682f8e63cc77977fcb4a79"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.11/byj-a2a-0.6.11-linux-amd64"
      sha256 "dd3b806bbd887fc5d3e0fd6fbb36908704e7714abb20fd8b46067f834c8c1ecb"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.11", shell_output("#{bin}/byj-a2a version")
  end
end
