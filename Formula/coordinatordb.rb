class Coordinatordb < Formula
  desc "High-performance single-binary columnar SQL database"
  homepage "https://coordinatordb.com"
  license "Elastic-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.32/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "7f426e3a20774f2e2efcf8fde33f3bf206376ef791882b073c2625538daa2691"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.32/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "9be21db77bc454f68ed1d4c9eba70b47d584fb4d339b8d6a1fce09d719b3e01e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.32/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87ee1d11bb3af5dfbfd670c5f891bd4cbe6fcc7eba448fccda45b3c3d304b9ea"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.32/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87af1f7c5756d8bb050ad619e162a0d9b365f9945cfb1b0a61d81d64d3f93ab3"
    end
  end

  def install
    bin.install "coordinator-db"
  end

  def caveats
    <<~EOS
      The CoordinatorDB executable is installed as `coordinator-db`.
      Background service data is stored in #{var}/coordinatordb.

      Connect via CLI or open the Browser Playground:
        coordinator-db client
        http://127.0.0.1:24702/play
    EOS
  end

  service do
    run [opt_bin/"coordinator-db", "serve", "--path", var/"coordinatordb"]
    keep_alive true
    working_dir var/"coordinatordb"
    log_path var/"log/coordinatordb.log"
    error_log_path var/"log/coordinatordb.err.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coordinator-db --version")
    system bin/"coordinator-db", "init", "--path", testpath/"db"
    assert_path_exists testpath/"db/config.xml"
  end
end
