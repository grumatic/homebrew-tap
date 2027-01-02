# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.10 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.10"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.10/byj-a2a-0.6.10-macos-arm64"
      sha256 "7580993e6e1c33efdee8342c6c5e5e5254c1c548b0b3fb29de6f3c542331971a"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.10/byj-a2a-0.6.10-macos-amd64"
      sha256 "1e931d8432a0f90f151cfc58f57378b9c2995f4d942588d14ee95942b5bafcc5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.10/byj-a2a-0.6.10-linux-arm64"
      sha256 "13d1185fc8becf7c8521bd458b63821194af030a3a196c7f729e592339b0e63d"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.10/byj-a2a-0.6.10-linux-amd64"
      sha256 "3dc4e117299651948399fe107402a8e240664dea9b64121a0bbf504c7bedfaa5"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.10", shell_output("#{bin}/byj-a2a version")
  end
end
