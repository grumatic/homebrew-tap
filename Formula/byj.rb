# Written by byj's dev/brew-formula.sh from grumatic/homebrew-tap's v0.3.24 release — regenerate it, do not edit.
class Byj < Formula
  desc "brainyard's agent runtime on jolt"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.3.24"

  on_macos do
    depends_on "openssl@3"
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.24/byj-0.3.24-macos-arm64"
      sha256 "8cd4631960b32638daf1008ebd77de42d440c4a3c65e0bd5a5872603d11da159"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.24/byj-0.3.24-macos-amd64"
      sha256 "0488097f4703be1fe0b64747c9f4f2054e4521aa6c4510c9c20b5ca64a4815b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.24/byj-0.3.24-linux-arm64"
      sha256 "696de58ae82d125d0aad20da487eb23343e107812ccb9c965180818fb799aee5"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/v0.3.24/byj-0.3.24-linux-amd64"
      sha256 "f8187121210134721757a7414e944b32fb53d1715e8e5ac3ea716a7e0abb0930"
    end
  end

  def install
    bin.install Dir["*"].first => "byj"
  end

  test do
    assert_match "byj v0.3.24 ", shell_output("#{bin}/byj --version")
  end
end
