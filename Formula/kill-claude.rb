class KillClaude < Formula
  desc "Migrate Claude/Anthropic configs to AGENTS.md and enforce CI/hook bans"
  homepage "https://github.com/thoughtpunch/kill-claude"
  url "https://files.pythonhosted.org/packages/bf/03/94917abd8cecc53e3a2818d1e1f5d988a465ba107e569bbf5a19e57a0349/kill_claude-0.3.1.tar.gz"
  sha256 "8adc547d5c7f080f9f4ba6b4413de310942fb0b2abaac5c1f5c5885f967691aa"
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
