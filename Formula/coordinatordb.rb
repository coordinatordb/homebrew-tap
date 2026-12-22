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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.27/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "bc59a57b8451e5eaac022f08322b9dfbd1dcebe1e073fb70d50fa1281dc2df00"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.27/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "28cc9ce0e9a397d1202fe4edc8f500c33659ccc403bb848cb843e7e1f0665116"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.27/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7de5ad28225be17b01769c62630e7c2eeeb5fd1f0757f8a996158d3476389500"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.27/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5871bab8cd0b5f0c623c0b040ee12e88265aa3cfe597b814e2b7607fc828ae7f"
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
