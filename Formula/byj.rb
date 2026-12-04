# Written by byj's dev/brew-formula.sh from grumatic/homebrew-tap's v0.3.23 release — regenerate it, do not edit.
class Byj < Formula
  desc "brainyard's agent runtime on jolt"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.3.23"

  on_macos do
    depends_on "openssl@3"
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.23/byj-0.3.23-macos-arm64"
      sha256 "581b73d304b612afbe87fd3be560978cb145d35dcceb1aaf22a551c311cb184a"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.23/byj-0.3.23-macos-amd64"
      sha256 "e40a94c50a7bb8df40c8dcb6d0608cf44603a302d421ee944aa679c2b25516b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.23/byj-0.3.23-linux-arm64"
      sha256 "c8278504c6e84bde9a25a1ba3652ed018a8e0ae75a2789058b7c3e4a4ed2c269"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.23/byj-0.3.23-linux-amd64"
      sha256 "92b5914eeee5b63de5d39a164b82745ee77ca891264567be2458be67f9df8b0b"
    end
  end

  def install
    bin.install Dir["*"].first => "byj"
  end

  test do
    assert_match "byj v0.3.23 ", shell_output("#{bin}/byj --version")
  end
end
