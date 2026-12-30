# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.5 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.5"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.5/byj-a2a-0.6.5-macos-arm64"
      sha256 "ab6c2b238b324f2b81b0c21babed344f5e439780ccc6e24647d7a11ed8f61cdb"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.5/byj-a2a-0.6.5-macos-amd64"
      sha256 "b95cd62138c3b7d6f2900ec3f9f009a34cbbf20bb049ae657e743cd9e43212bf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.5/byj-a2a-0.6.5-linux-arm64"
      sha256 "3783c5cc88490403da10bd0aaf108555ffa7f119da6e553eff564a3f95d0f9b3"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.5/byj-a2a-0.6.5-linux-amd64"
      sha256 "111c741fe0918c1bd8c098403a3f38932ff37c7d1b2428bfd41eb6664ba35348"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.5", shell_output("#{bin}/byj-a2a version")
  end
end
