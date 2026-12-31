class KillClaude < Formula
  desc "Migrate Claude/Anthropic configs to AGENTS.md and enforce CI/hook bans"
  homepage "https://github.com/thoughtpunch/kill-claude"
  url "https://files.pythonhosted.org/packages/f3/6a/2d25c5a2a44ae3eeee59db4a4482332df15bdd2b270ac0886a5db24b9758/kill_claude-0.6.0.tar.gz"
  sha256 "4ba806d81ba724503734b79dca9a5e6223cb391fb91961ab81361515c6e88959"
  license "MIT"
  head "https://github.com/thoughtpunch/kill-claude.git", branch: "main"

  depends_on "python@3.13"

  def install
    python3 = Formula["python@3.13"].opt_bin/"python3.13"
    system python3, "-m", "venv", libexec
    system libexec/"bin/pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink libexec/"bin/kill-claude"
  end

  def caveats
    <<~EOS
      Launch the interactive TUI inside any git repository:
        kill-claude

      Or run headless CLI commands (dry-run by default for sweep/history/pr):
        kill-claude scan . --machine
        kill-claude sweep .
        kill-claude guard . --dry-run

      For optional git history rewriting (`kill-claude history --apply`), install:
        brew install git-filter-repo
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kill-claude --version")
    (testpath/"CLAUDE.md").write("# Synthetic legacy instructions\n")
    output = shell_output("#{bin}/kill-claude scan #{testpath} --no-history --json", 1)
    assert_match '"CLAUDE.md"', output
  end
end
