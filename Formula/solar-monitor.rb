class SolarMonitor < Formula
  desc "Universal home solar & battery monitoring CLI and MCP server"
  homepage "https://github.com/thoughtpunch/solar-monitor"
  url "https://files.pythonhosted.org/packages/6b/a0/9434a603739c9db84e7f734b11e424500d0da545e686af60a9417c281c3c/solar-monitor-0.4.1.tar.gz"
  sha256 "f0bb653b9ecc991f70261972df3b7c3f70f348a84944fa48d072b6483fb4cee6"
  license "MIT"
  head "https://github.com/thoughtpunch/solar-monitor.git", branch: "main"

  depends_on "python@3.13"

  def install
    python3 = Formula["python@3.13"].opt_bin/"python3.13"
    system python3, "-m", "venv", libexec
    system libexec/"bin/pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink libexec/"bin/solar-monitor"
    bin.install_symlink libexec/"bin/solar-monitor-mcp"
  end

  def caveats
    <<~EOS
      Try Solar Monitor immediately with the built-in simulator (no hardware required):
        solar-monitor status --adapter demo
        solar-monitor forecast --overnight --adapter demo

      Generate MCP configs for Claude Code, OpenAI Codex, Antigravity, Hermes, and Cursor:
        solar-monitor mcp-config --client all

      To connect real solar hardware (Sol-Ark, Enphase, SolarEdge, Tesla, Fronius,
      Modbus TCP, Home Assistant, or MQTT), create a ~/.config/solar-monitor/.env file
      or export adapter variables in your shell.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/solar-monitor --version")
    output = shell_output(
      "SOLAR_ADAPTER=demo SOLAR_NO_DOTENV=1 #{bin}/solar-monitor status --adapter demo --json",
    )
    assert_match '"adapter": "demo"', output
    assert_match "Solar Monitor MCP server", shell_output("#{bin}/solar-monitor-mcp --help")
  end
end
