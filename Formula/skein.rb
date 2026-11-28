class Skein < Formula
  desc "Skein's vault engine for people and agents: renames that keep links, backlinks, MCP"
  homepage "https://github.com/teze-ltd/skein-skills"
  url "https://github.com/teze-ltd/skein-skills/releases/download/v0.1.1/skein-0.1.1-macos.zip"
  sha256 "a5e37a20c785e44aea7d39224f0202f5f8ceac98e558f3d0ea34b95ded71da02"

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
