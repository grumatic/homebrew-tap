# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.4 release — regenerate it, do not edit.
class ByjShare < Formula
  desc "Shares a byj or Claude Code session through the Brainyard Share relay"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.4"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.4/byj-share-0.6.4-macos-arm64"
      sha256 "24eb265d0ce4859122ea1d4b9e422a82bf87c9ee9f8d0066430bd067ae429557"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.4/byj-share-0.6.4-macos-amd64"
      sha256 "ee12eb376dac5b85e41ce8ba134d94035fa6b257dae954336c3659d53178355d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.4/byj-share-0.6.4-linux-arm64"
      sha256 "abace4a86c83e6e79e59cb69861a65bebc721182543b6a2c2890555cc5975957"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.4/byj-share-0.6.4-linux-amd64"
      sha256 "42dcb4c7c1bae7583da1894764d266b1b9dc5a20355c48a601850f9866f3bb62"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-share"
  end

  test do
    assert_match "byj-share 0.6.4", shell_output("#{bin}/byj-share version")
  end
end
