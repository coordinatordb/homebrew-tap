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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.31/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "d579c8525b73ea92ec55db7c6dd974e5bc91ae532a7b62abb3397acba242e72c"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.31/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "e9c9c93a23fe841be6adcb2b2f7ac16f22159648d69e187795708634839a1225"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.31/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4bd8fa7fc54afa935b39be9f55b00a3c0055ba5a4acebcef57eb3be57166db8b"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.31/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "076e56ff5a20009565b3f945246ce23a74e7d2d76b65411632fab1c4ffdf680a"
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
