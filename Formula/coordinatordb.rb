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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.40/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "3468f5b93429fdd8de44282a2e72afe1f22722055f441c03e6a7818be100b102"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.40/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "ee16e4112f79f98487a857e0124927e0fffca227ae726b15c9295d8b6e3b128d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.40/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b666a58c2af9c0db097c3678d4d13dcdfcb217cb716dcfb7b61e5a1f11f3b921"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.40/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24d726073d1b1ba6c0a61ba32cb7d0f0ebce4a31c37f20dce6730c115f22966c"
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
