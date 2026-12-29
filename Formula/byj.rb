# Written by byj's dev/brew-formula.sh from grumatic/homebrew-tap's v0.3.27 release — regenerate it, do not edit.
class Byj < Formula
  desc "brainyard's agent runtime on jolt"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.3.27"

  on_macos do
    depends_on "openssl@3"
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.27/byj-0.3.27-macos-arm64"
      sha256 "d99bf95c6b03b486455b9816d10f56c17c3e837a89c5e86ae7942c338d33f259"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.27/byj-0.3.27-macos-amd64"
      sha256 "7cb7b090738d7e66fcdf61484c9ccd853e219cd5ce3b5297655373879222075a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.27/byj-0.3.27-linux-arm64"
      sha256 "d2639d5ffe49026ec4ae2e710f0458d145dedb1f4f2437f277c1e96e8886c499"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.27/byj-0.3.27-linux-amd64"
      sha256 "bacd11350dc3fd71fff7a67c346a229f70562783ec7b54c2d59bd7015f40ffa9"
    end
  end

  def install
    bin.install Dir["*"].first => "byj"
  end

  test do
    assert_match "byj v0.3.27 ", shell_output("#{bin}/byj --version")
  end
end
