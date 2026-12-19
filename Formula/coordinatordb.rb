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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.22/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "de673293f059f6f6783dbb4d3b3c04b4a84290fe6d927fc6f96fd48dbce409c8"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.22/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "137a38b4bc0cf8d33c9efe06a4d1b89cadbf46854050683c8a5c24763767db76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.22/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "054c630633487d26990f2327cc5dd559b28632c7d9ee8fa556f93c950707607e"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.22/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9dfe79a8c2c5cb7bddb6318006fe50f7f5bcf9691502f986d3accec9a059c1df"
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
