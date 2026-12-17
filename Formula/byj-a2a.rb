# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.2 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.2"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.2/byj-a2a-0.6.2-macos-arm64"
      sha256 "00d7bf76e6845fc12ef49df328347568e9cf03a7640c6d4b95761e49cbcef0d7"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.2/byj-a2a-0.6.2-macos-amd64"
      sha256 "454b57317f49277814982cc68e7c8c6928aea5d02831990dfe110af00c4f5505"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.2/byj-a2a-0.6.2-linux-arm64"
      sha256 "608acbf14a4796e27dbf3694f8575f48f35f11c459e197fe462279649f6d6754"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.2/byj-a2a-0.6.2-linux-amd64"
      sha256 "c3e4e1cc99720891a967dd2eda84d0579e974a089681422a6caaaffb8ecdf60f"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.2", shell_output("#{bin}/byj-a2a version")
  end
end
