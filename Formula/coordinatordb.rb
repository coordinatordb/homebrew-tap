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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.35/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "d23de6f1dd742ba78aeedd475467edd7599e458bb8c75bfc687e2df485f580ac"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.35/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "0c595e5f233d35eb050048713b9adba64e1cc7673b3363f80e1cd47cabbd4aaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.35/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "257f9c9145c0b1476db76de6c75497ef1303500eed1c5903aa68c8d7da15be9e"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.35/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b65b35a6d2e5c03e1354c153fed75429235d23e8e91680cb0c2af844633e18c"
    end
  end

  def install
    bin.install "coordinatordb"
  end

  def caveats
    <<~EOS
      The CoordinatorDB executable is installed as `coordinatordb`.
      Background service data is stored in #{var}/coordinatordb.

      Connect via CLI or open the Browser Playground:
        coordinatordb client
        http://127.0.0.1:24702/play
    EOS
  end

  service do
    run [opt_bin/"coordinatordb", "serve", "--path", var/"coordinatordb"]
    keep_alive true
    working_dir var/"coordinatordb"
    log_path var/"log/coordinatordb.log"
    error_log_path var/"log/coordinatordb.err.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coordinatordb --version")
    system bin/"coordinatordb", "init", "--path", testpath/"db"
    assert_path_exists testpath/"db/config.xml"
  end
end
