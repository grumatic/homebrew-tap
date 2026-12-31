# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.6.7 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.6.7"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.7/byj-a2a-0.6.7-macos-arm64"
      sha256 "755093745e5c82fc4830aa481d7be00531dcb4814edfc5308b1bf138d1893b6a"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.7/byj-a2a-0.6.7-macos-amd64"
      sha256 "d9242b258cae7008e2c87e399e5e7e7c3cbaef9d95e6484c785213bf3b2b8f83"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.7/byj-a2a-0.6.7-linux-arm64"
      sha256 "47eedbbab15934b9a4cf4d7adb3aa59c90a3fbc32fc06f80f48f734097818c93"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.6.7/byj-a2a-0.6.7-linux-amd64"
      sha256 "c458cac08c975b79f5640bf5228ae33f35b7852a274586532f2ab9e99ede99d8"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.6.7", shell_output("#{bin}/byj-a2a version")
  end
end
