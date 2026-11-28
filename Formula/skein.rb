class Skein < Formula
  desc "Skein's vault engine for people and agents: renames that keep links, backlinks, MCP"
  homepage "https://github.com/teze-ltd/skein-skills"
  url "https://github.com/teze-ltd/skein-skills/releases/download/v0.1.2/skein-0.1.2-macos.zip"
  sha256 "5358f230ed70d6f75b9c465cd77e307c4231aa2b5ce49e1806fb5eff3ecaba61"

  depends_on macos: :sonoma

  def install
    bin.install "skein"
  end

  test do
    assert_match "skein #{version}", shell_output("#{bin}/skein --version")
    (testpath/"Vault/A.md").write("a\n")
    (testpath/"Vault/B.md").write("[[A]]\n")
    system bin/"skein", "rename", "A", "Alpha", "--vault", testpath/"Vault"
    assert_equal "[[Alpha]]\n", (testpath/"Vault/B.md").read
  end
end
