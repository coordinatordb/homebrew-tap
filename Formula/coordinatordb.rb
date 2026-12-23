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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.29/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "54e2fa9afd536315165d0c273ba0f6ecae5b16bacdebe4cbb9176c380d75a420"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.29/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "103dec88f2c257d05c959dc42244a45a23cc5382ea7777caeabc0a8b8be00f24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.29/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a237a675c814183d6c8924760541dd4c04ea794d9b2d7d37193df22a45a7494e"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.29/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad07034baa1fbd8a70660ea845db2846926807ec774486bdb1ccb9cfc9bca7bb"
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
