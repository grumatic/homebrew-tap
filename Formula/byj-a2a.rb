# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.4 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.4"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.4/byj-a2a-0.6.4-macos-arm64"
      sha256 "a5407b82bf61d5958ce0a65c9a0ad24ea400e75fb87374c67cab85f373c7b125"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.4/byj-a2a-0.6.4-macos-amd64"
      sha256 "f029376ce3f0d95b300b8d03765799324f1b91c169b58adbe0f3747e89af2c74"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.4/byj-a2a-0.6.4-linux-arm64"
      sha256 "b96c5dcb1bc3d06bf0aae71001a30f680a76880b212b81f9292deb29202f387f"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.4/byj-a2a-0.6.4-linux-amd64"
      sha256 "3ab17caa06c6db3094d1850641696c2153fd884d4abe8b399c10390434ef646d"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.4", shell_output("#{bin}/byj-a2a version")
  end
end
