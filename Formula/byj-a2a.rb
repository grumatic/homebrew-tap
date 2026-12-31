# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.9 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.9"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.9/byj-a2a-0.6.9-macos-arm64"
      sha256 "68a8a1ac18dc47b4c6ee009763ec708943c08c5835dcbb164fdb2a83acb4d896"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.9/byj-a2a-0.6.9-macos-amd64"
      sha256 "69f2b7b8dff62f7f04687e4b79146b0ddd4e3a596c6c500fe621ed81c55a6454"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.9/byj-a2a-0.6.9-linux-arm64"
      sha256 "546d7aa405b10ffc4552befb659c60131bffd39aa9f04dcd4d50ba128e3b87ed"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.9/byj-a2a-0.6.9-linux-amd64"
      sha256 "46a224ac5d39c1e451269d1b82f6ec9fbbb6ff410f6cc0ff6a92ac24cc82e6fc"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.9", shell_output("#{bin}/byj-a2a version")
  end
end
