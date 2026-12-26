# Written by byj's dev/brew-formula.sh from grumatic/homebrew-tap's v0.3.26 release — regenerate it, do not edit.
class Byj < Formula
  desc "brainyard's agent runtime on jolt"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.3.26"

  on_macos do
    depends_on "openssl@3"
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.26/byj-0.3.26-macos-arm64"
      sha256 "6a2ac38608f5c42534fac3df3909e3d6eecd8f19134cb12e79c1f9ba7e82ebd4"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.26/byj-0.3.26-macos-amd64"
      sha256 "f9c2e9c19a439d6543b80d7f119b80f33df0f8a117aca46653a163910d769d6f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.26/byj-0.3.26-linux-arm64"
      sha256 "4fd9755a3b3a460fc1345c37ddb5603090ca85e9c2c9f79e61497ad089a4e862"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.26/byj-0.3.26-linux-amd64"
      sha256 "9cf972321450c9c66f6d9c4312f2f355cd93be96fecfcad03a6e62a7907068c9"
    end
  end

  def install
    bin.install Dir["*"].first => "byj"
  end

  test do
    assert_match "byj v0.3.26 ", shell_output("#{bin}/byj --version")
  end
end
