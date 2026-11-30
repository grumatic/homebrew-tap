# Written by brainyard-apps' dev/app-release.sh from grumatic/homebrew-tap's review-v0.1.0 release — regenerate it, do not edit.
class BrainyardReview < Formula
  desc "Brainyard Review, a web app on byj, the coding agent"
  homepage "https://github.com/grumatic/homebrew-tap"
  url "https://github.com/grumatic/homebrew-tap/releases/download/review-v0.1.0/brainyard-review-0.1.0.tar.gz"
  sha256 "f356754e878516a6cd09db20aff31b6a79d5654fb54315e7e3e784b5c96c0c95"
  version "0.1.0"

  depends_on "node"
  depends_on "git"
  depends_on "grumatic/tap/byj"

  def install
    libexec.install Dir["*"]
    (bin/"brainyard-review").write_env_script libexec/"bin/brainyard-review", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  def caveats
    s = <<~EOS
      Run it in a project directory, then open the address it prints:
        cd ~/your/project && brainyard-review
      It listens on 127.0.0.1:3200 (--port, --host to change).
    EOS
    s
  end

  test do
    assert_match "brainyard-review 0.1.0", shell_output("#{bin}/brainyard-review --version")
  end
end
