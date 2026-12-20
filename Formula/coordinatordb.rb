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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.24/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "49b6696349c42634f49c9408c1d8e8818f079d69ac88236e6ab0b20569c3b788"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.24/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "de6e473fc9b15bd63f04c56ee5fa0156f658aaed9af9ffbf676bc04e9bf35a1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.24/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3b286a3c150b5d1ddae27370c5b1977f501ba3c7e48aa173eb3a5dd299d4272"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.24/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0cd6c61e84a4456d81d91d9264f66b41e052f587fda335f97908532d30c1bd46"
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
