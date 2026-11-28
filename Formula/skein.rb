# Source of Formula/skein.rb in github.com/teze-ltd/homebrew-tap.
# For a new version: Scripts/build-skein-cli-release.sh, attach the zip to a
# release of teze-ltd/skein-skills, then update url and sha256 here and copy
# the file to the tap.
class Skein < Formula
  desc "Vault engine for people and agents: notes, boards, folders, exports, MCP"
  homepage "https://github.com/teze-ltd/skein-skills"
  url "https://github.com/teze-ltd/skein-skills/releases/download/v0.1.4/skein-0.1.4-macos.zip"
  sha256 "9d3cb23c4e019d16855f3806e96d08b48aa80e8471a8a5fc217dfd1c122971b1"

  depends_on macos: :sonoma

  def install
    # The binary finds the maths fonts in its own folder.
    libexec.install "skein", "SwiftMath_SwiftMath.bundle"
    bin.install_symlink libexec/"skein"
  end

  test do
    assert_match "skein #{version}", shell_output("#{bin}/skein --version")
    (testpath/"Vault/A.md").write("a\n")
    (testpath/"Vault/B.md").write("[[A]]\n")
    system bin/"skein", "rename", "A", "Alpha", "--vault", testpath/"Vault"
    assert_equal "[[Alpha]]\n", (testpath/"Vault/B.md").read
    (testpath/"Vault/M.md").write("Euler $e^{i\\pi} + 1 = 0$\n")
    system bin/"skein", "export", "M", "pdf", "--out", testpath, "--vault", testpath/"Vault"
    assert_path_exists testpath/"M.pdf"
  end
end
