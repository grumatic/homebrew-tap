# Written by Share's dev/share-release.sh from grumatic/homebrew-tap's share-v0.5.0 release — regenerate it, do not edit.
class ByjA2a < Formula
  desc "byj's agents over the Agent2Agent protocol, and remote agents as byj's tools"
  homepage "https://github.com/grumatic/homebrew-tap"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.5.0/byj-a2a-0.5.0-macos-arm64"
      sha256 "00804d07b9beb2f56741f1e1104b52df85eccde615406d8d26427df3f38dc2f2"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.5.0/byj-a2a-0.5.0-macos-amd64"
      sha256 "013b97d32c92627ac9ae6739ad0fab672c34ad27e4fa2efb28a6470fd7226a1d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.5.0/byj-a2a-0.5.0-linux-arm64"
      sha256 "8fef5e3c5121afe3b97a41a908e1afea7c0027e71638673f80fe9197a522ff68"
    end
    on_intel do
      url "https://github.com/grumatic/homebrew-tap/releases/download/share-v0.5.0/byj-a2a-0.5.0-linux-amd64"
      sha256 "3329444938268617d8690987587d96ff2c862aa901ad40ffba83838438b8689b"
    end
  end

  def install
    bin.install Dir["*"].first => "byj-a2a"
  end

  test do
    assert_match "byj-a2a 0.5.0", shell_output("#{bin}/byj-a2a version")
  end
end
