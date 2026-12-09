# Written by brainyard-apps' dev/app-release.sh from grumatic/homebrew-tap's studio-v0.1.0 release — regenerate it, do not edit.
class BrainyardStudio < Formula
  desc "Brainyard Agent Studio, a web app on byj, the coding agent"
  homepage "https://github.com/grumatic/homebrew-tap"
  url "https://github.com/grumatic/homebrew-tap/releases/download/studio-v0.1.0/brainyard-studio-0.1.0.tar.gz"
  sha256 "10d42815ee16ea3e3ceb12a09103953a481790799869352d5f5cb228889f7f1c"
  version "0.1.0"

  depends_on "node"
  depends_on "git"
  depends_on "grumatic/tap/byj"

  def install
    byj = Formula["grumatic/tap/byj"]
    odie "brainyard-studio needs byj 0.3.22 or later, the tap has #{byj.version}: brew update" if byj.version < Version.new("0.3.22")
    libexec.install Dir["*"]
    (bin/"brainyard-studio").write_env_script libexec/"bin/brainyard-studio", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  def caveats
    s = <<~EOS
      Run it in a project directory, then open the address it prints:
        cd ~/your/project && brainyard-studio
      It listens on 127.0.0.1:3400 (--port, --host to change).
    EOS
    s
  end

  test do
    assert_match "brainyard-studio 0.1.0", shell_output("#{bin}/brainyard-studio --version")
  end
end
