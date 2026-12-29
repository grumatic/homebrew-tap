# Written by brainyard-apps' dev/app-release.sh from grumatic/homebrew-tap's workbench-v0.3.3 release — regenerate it, do not edit.
class BrainyardWorkbench < Formula
  desc "Web workbench for byj, the coding agent: sessions, terminals, files and changes"
  homepage "https://github.com/grumatic/homebrew-tap"
  url "https://github.com/grumatic/homebrew-tap/releases/download/workbench-v0.3.3/brainyard-workbench-0.3.3.tar.gz"
  sha256 "9d005f730dcf7c7060777577df63a51904ec3fa5329ddbd8f831babb20d46bb9"
  version "0.3.3"

  depends_on "node"
  depends_on "git"
  depends_on "grumatic/tap/byj"
  depends_on "beads"
  depends_on "grumatic/tap/byj-share"
  depends_on "tmux"

  def install
    byj = Formula["grumatic/tap/byj"]
    odie "brainyard-workbench needs byj 0.3.26 or later, the tap has #{byj.version}: brew update" if byj.version < Version.new("0.3.26")
    # the menu bar item (--tray, decision 0019): AppKit only, built on a Mac
    on_macos do
      system "swiftc", "-O", "-swift-version", "5", "-o", "bin/brainyard-workbench-tray", "tray/WorkbenchTray.swift"
    end
    libexec.install Dir["*"]
    (bin/"brainyard-workbench").write_env_script libexec/"bin/brainyard-workbench", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  def caveats
    s = <<~EOS
      Run it in a project directory, then open the address it prints:
        cd ~/your/project && brainyard-workbench
      It listens on 127.0.0.1:3000 (--port, --host to change).
    EOS
    s += <<~EOS if OS.mac?
      In the menu bar, with Start at Login there:
        cd ~/your/project && brainyard-workbench --tray
    EOS
    s
  end

  test do
    assert_match "brainyard-workbench 0.3.3", shell_output("#{bin}/brainyard-workbench --version")
  end
end
