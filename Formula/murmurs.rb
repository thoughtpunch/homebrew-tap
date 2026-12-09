class Murmurs < Formula
  desc "Read-only CLI and MCP server for Apple Voice Memos and on-device transcripts"
  homepage "https://github.com/thoughtpunch/murmurs"
  url "https://files.pythonhosted.org/packages/00/94/67b5f980361e4bdbcf0b6fe9ed591e2a1f833595fed207d1bfc5accd12ca/murmurs-0.2.2.tar.gz"
  sha256 "72fbb1f5c5b8ee27d1056a84e7f734b11e424500d0da545e686af60a9417c281c3c"
  license "MIT"
  head "https://github.com/thoughtpunch/murmurs.git", branch: "main"

  depends_on :macos
  depends_on "python@3.13"

  def install
    python3 = Formula["python@3.13"].opt_bin/"python3.13"
    system python3, "-m", "venv", libexec
    system libexec/"bin/pip", "install", "--no-cache-dir", "#{buildpath}[mcp]"
    bin.install_symlink libexec/"bin/murmurs"
  end

  def caveats
    <<~EOS
      Grant Full Disk Access to the terminal or AI app running murmurs in:
        System Settings -> Privacy & Security -> Full Disk Access

      Verify your setup:
        murmurs doctor
        murmurs status

      Register the read-only MCP server:
        claude mcp add --scope user murmurs -- #{opt_bin}/murmurs mcp
        codex mcp add murmurs -- #{opt_bin}/murmurs mcp
        agy mcp add murmurs -- #{opt_bin}/murmurs mcp
    EOS
  end

  test do
    assert_match "murmurs #{version}", shell_output("#{bin}/murmurs --version")

    lib_dir = testpath/"Recordings"
    cache_dir = testpath/"cache"
    lib_dir.mkpath

    system libexec/"bin/python", "-c", <<~PYTHON
      import sqlite3
      from pathlib import Path

      db = Path("#{lib_dir}") / "CloudRecordings.db"
      con = sqlite3.connect(db)
      con.execute("CREATE TABLE ZFOLDER (Z_PK INTEGER PRIMARY KEY, ZENCRYPTEDNAME TEXT)")
      con.execute(
          "CREATE TABLE ZCLOUDRECORDING ("
          "Z_PK INTEGER PRIMARY KEY, ZDATE REAL, ZDURATION REAL, "
          "ZENCRYPTEDTITLE TEXT, ZCUSTOMLABEL TEXT, ZPATH TEXT, ZUNIQUEID TEXT, ZFOLDER INTEGER)"
      )
      con.execute(
          "INSERT INTO ZCLOUDRECORDING VALUES (1, 818288140.0, 12.0, 'Brew Test', NULL, 'test.m4a', 'brew-test-1', NULL)"
      )
      con.commit()
      con.close()
    PYTHON

    out = shell_output("#{bin}/murmurs --library #{lib_dir} --cache #{cache_dir} status")
    assert_match '"recordings": 1', out

    mcp_out = shell_output("#{libexec}/bin/python -c \"from murmurs import mcp_server; print(mcp_server.build().name)\"")
    assert_equal "murmurs", mcp_out.strip
  end
end
