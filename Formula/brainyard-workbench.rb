# Written by brainyard-apps' dev/app-release.sh from grumatic/homebrew-tap's workbench-v0.2.4 release — regenerate it, do not edit.
class BrainyardWorkbench < Formula
  desc "Web workbench for byj, the coding agent: sessions, terminals, files and changes"
  homepage "https://github.com/grumatic/homebrew-tap"
  url "https://github.com/grumatic/homebrew-tap/releases/download/workbench-v0.2.4/brainyard-workbench-0.2.4.tar.gz"
  sha256 "106289bc72d37f649447387c5684a21120a6703fa8477366ec918248e633e150"
  version "0.2.4"

  depends_on "node"
  depends_on "git"
  depends_on "grumatic/tap/byj"
  depends_on "grumatic/tap/byj-share"
  depends_on "tmux"

  def install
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
    assert_match "brainyard-workbench 0.2.4", shell_output("#{bin}/brainyard-workbench --version")
  end
end
