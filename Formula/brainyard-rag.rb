# Written by brainyard-apps' dev/app-release.sh from grumatic/homebrew-tap's rag-v0.1.0 release — regenerate it, do not edit.
class BrainyardRag < Formula
  desc "RAG web app on byj, the coding agent: documents in Neo4j, searched and asked about"
  homepage "https://github.com/grumatic/homebrew-tap"
  url "https://github.com/grumatic/homebrew-tap/releases/download/rag-v0.1.0/brainyard-rag-0.1.0.tar.gz"
  sha256 "f47a53bf6d9186196cdc29ad568c1f8695077914b565c2b60b268e53b36f714e"
  version "0.1.0"

  depends_on :macos
  depends_on "node"
  depends_on "git"
  depends_on "grumatic/tap/byj"

  def install
    libexec.install Dir["*"]
    (bin/"brainyard-rag").write_env_script libexec/"bin/brainyard-rag", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  def caveats
    <<~EOS
      Run it in a project directory, then open the address it prints:
        cd ~/your/project && brainyard-rag
      It listens on 127.0.0.1:3100 (--port, --host to change).
    EOS
  end

  test do
    assert_match "brainyard-rag 0.1.0", shell_output("#{bin}/brainyard-rag --version")
  end
end
