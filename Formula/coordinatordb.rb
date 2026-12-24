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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.33/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "65b632e918c3939d33552f12ab4cd1a26fbd99c374ccf93f1b3fca656d2162eb"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.33/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "002e54a1fa39303fc54fe91d929b6805bd5502757928c10d45584c1b033bde45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.33/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9175a2f41f92909736fcccf112721a6205776dddc9adfb96cd80d04c0d10e5f7"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.33/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "268eeedcce008bb13203af76209b9e75c9e758cffe70aae1f8dd8384bfdeb953"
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
