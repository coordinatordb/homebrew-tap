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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.25/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "4e0cacf15805acfee1d20789d20e6268bfd371e8eba00cde549b5fea7664c978"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.25/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "b16b21295d12392175d561b71ce78c29e0e14332aab8e15ef3a1f3e2aa448701"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.25/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cc1f6afb61da7c67e3b2a8ddc6cee28dabdab549bf63c74bed44c370398d9634"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.25/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "340a26116f49bea988ceba88851ea17eb8b5aae9ace942642fcb080420c3542f"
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
