# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.4.1 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.4.1/byj-a2a-0.4.1-macos-arm64"
      sha256 "0f3edf3682d6f888588555846fec7045cfadc491c8ee8389a87061910469c802"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.4.1/byj-a2a-0.4.1-macos-amd64"
      sha256 "bdd9b52c39a3d89d27bab48b8824ae68e558576488498b650d56f724bff9b171"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.4.1/byj-a2a-0.4.1-linux-arm64"
      sha256 "cafc3c2b8e5e8baca5dbbcf0dab2b2749def632a08a06cd87075ed23e7525dbb"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.4.1/byj-a2a-0.4.1-linux-amd64"
      sha256 "a4715ec126a28e1b092dd1bfad29584f6b5af95561343d7b0bc2ec09987e517c"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.4.1", shell_output("#{bin}/byj-a2a version")
  end
end
