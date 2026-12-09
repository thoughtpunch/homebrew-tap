class Postscanmail < Formula
  desc "Unofficial CLI, local OCR archive, and MCP server for PostScan Mail"
  homepage "https://github.com/thoughtpunch/postscanmail-mcp"
  url "https://github.com/thoughtpunch/postscanmail-mcp/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "842106aff2a45db3599f1e740f2afc6f5777f04abae09d4c93de21ef39595efb"
  license "MIT"
  head "https://github.com/thoughtpunch/postscanmail-mcp.git", branch: "main"

  depends_on "poppler"
  depends_on "python@3.13"
  depends_on "tesseract"

  def install
    python3 = Formula["python@3.13"].opt_bin/"python3.13"
    system python3, "-m", "venv", libexec
    system libexec/"bin/pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink libexec/"bin/psm"
    bin.install_symlink libexec/"bin/postscanmail-mcp"
  end

  def caveats
    <<~EOS
      Store your PostScan Mail API key in ~/.config/postscanmail/.env:
        mkdir -p ~/.config/postscanmail
        printf 'POSTSCANMAIL_API_KEY=your_api_key_here\\n' > ~/.config/postscanmail/.env
        chmod 600 ~/.config/postscanmail/.env

      Then sync your archive and register the MCP server:
        psm sync
        psm stats
        claude mcp add --scope user postscanmail -- #{opt_bin}/postscanmail-mcp
        codex mcp add postscanmail -- #{opt_bin}/postscanmail-mcp
        agy mcp add postscanmail -- #{opt_bin}/postscanmail-mcp
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/psm --version")
    assert_match "PhysicalMailItem", shell_output("#{bin}/psm schema list")

    archive = testpath/"archive"
    ENV["PSM_DATA_DIR"] = archive.to_s
    ENV["MAIL_STORAGE_PATH"] = archive.to_s
    assert_match '"items": 0', shell_output("#{bin}/psm --json stats")

    mcp_name = shell_output(
      "#{libexec}/bin/python -c \"from postscanmail import mcp_server; print(mcp_server.server.name)\"",
    )
    assert_equal "postscanmail", mcp_name.strip
  end
end
