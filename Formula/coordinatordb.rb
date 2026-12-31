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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.47/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "e4650de5b2864fb3aed9fcdaf1ad4fa6bedb0dc77869991d8d897443a7bb13d6"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.47/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "8ca85e48d9b5214d582ff94c75cc2c1e4e75e9f0abc08d4826352f96a353efd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.47/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e52112202b42cbc7b2565c0b400aae11db55c053ff8593a22a66afc1a3b464a"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.47/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "502b973b6b3ae667260487455605bb8fb440f31add8b1992a9ce13c80b127a61"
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
