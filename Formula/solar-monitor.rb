class SolarMonitor < Formula
  desc "Universal home solar & battery monitoring CLI and MCP server"
  homepage "https://github.com/thoughtpunch/solar-monitor"
  url "https://github.com/thoughtpunch/solar-monitor/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "d61c7ecb88346a424bc564b11a7be966481d5a6d82387e93ddc70b950115d192"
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
