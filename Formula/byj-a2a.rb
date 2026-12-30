# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.6 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.6"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.6/byj-a2a-0.6.6-macos-arm64"
      sha256 "6f5cabd81a94b242e2b374a737ad34eb2712d07027c64eb64041b4b8ae1e49b5"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.6/byj-a2a-0.6.6-macos-amd64"
      sha256 "dada2d98f108df3a027e29c4066e2b5496eebfad333d51f1f5507293327d612e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.6/byj-a2a-0.6.6-linux-arm64"
      sha256 "f05fc99399d4124172148f4ec68fcefab08f57544b7f9b695723dcc0ee8352b3"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.6/byj-a2a-0.6.6-linux-amd64"
      sha256 "f845f491efd0000c1d67fc6cef0fe55e95b0dc3903cd3ee162198dcb9238705c"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.6", shell_output("#{bin}/byj-a2a version")
  end
end
