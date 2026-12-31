# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.8 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.8"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.8/byj-share-0.6.8-macos-arm64"
      sha256 "8cb90ffec4c733340b4666170a67b2c52bc40a01f7fb3535bf1f9c1abd1a911b"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.8/byj-share-0.6.8-macos-amd64"
      sha256 "9a95d02c46a84ca78d31dc8cb435be7a96162f53b60ab26ce1f206cda87108a2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.8/byj-share-0.6.8-linux-arm64"
      sha256 "84871e67400949be59eb6dc2f7bd26e4aa78d07be2c80345f44d7fae5c65be03"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.8/byj-share-0.6.8-linux-amd64"
      sha256 "77c175282390093eb18edff2b96e36a6801859ae5d335a8a609efd4e535879a2"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.8", shell_output("#{bin}/byj-share version")
  end
end
