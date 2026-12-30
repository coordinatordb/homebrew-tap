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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.45/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "c7e18f6ec8f078590d98721ec3d301069545f6c49d1427ec35e638cfad741aeb"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.45/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "e18824f437ce2f5f7d6bf182352b5b31fcca7b9468a2b291742e7bbb8a89f15a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.45/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "317aef474a2b5e1a9a86327016739d82d4edab046f32cbb3867c18d4699fc592"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.45/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8303e72b1c69613904d7afe21e8405298a58721f8809d89b661179c2615d20c8"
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
