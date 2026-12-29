# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.3 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.3"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.3/byj-a2a-0.6.3-macos-arm64"
      sha256 "6cc55e4d09951ffedd7cfb2541c24abb7473f42414bd46ebf0e6a946cb14e0b1"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.3/byj-a2a-0.6.3-macos-amd64"
      sha256 "66d92c4acfa101c973216544349dc7ce881f7f76584d9fa6752ed991993899e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.3/byj-a2a-0.6.3-linux-arm64"
      sha256 "530792e12295de1751cf152a1aa2b9a7f955577da9aa62f82db4c7cf8ea445bd"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.3/byj-a2a-0.6.3-linux-amd64"
      sha256 "2e94b39ac424ee3893ed072e035a39694b97316b0f2088bf535cb771e6a26445"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.3", shell_output("#{bin}/byj-a2a version")
  end
end
