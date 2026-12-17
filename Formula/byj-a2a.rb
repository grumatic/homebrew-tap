# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.1 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.1"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.1/byj-a2a-0.6.1-macos-arm64"
      sha256 "b65dfb66d626ea8f6f5e7604e171e8c9a2dbadcf4218efc345c6c8c54bfd9abf"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.1/byj-a2a-0.6.1-macos-amd64"
      sha256 "8fc801906ca8681199221e9a7854cbf76fa5c9be7a895c4a392972f6e8cee5b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.1/byj-a2a-0.6.1-linux-arm64"
      sha256 "376877cb48e5aa5e40cbed5095c051b0c83a4c31bc4dbaf91c2a994adcf64e02"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.1/byj-a2a-0.6.1-linux-amd64"
      sha256 "a2d5dbd5fd63b4bfb8bebe88f66b47176916a33805010db5459ec769bf319ead"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.1", shell_output("#{bin}/byj-a2a version")
  end
end
