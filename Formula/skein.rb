class Skein < Formula
  desc "Skein's vault engine for people and agents: renames that keep links, backlinks, MCP"
  homepage "https://github.com/teze-ltd/skein-skills"
  url "https://github.com/teze-ltd/skein-skills/releases/download/v0.1.0/skein-0.1.0-macos.zip"
  version "0.1.0"
  sha256 "6b08b5eaa08da34093cc26bd8ea1dd7ea2e548049697a590ac4abf935da3a2c3"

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
