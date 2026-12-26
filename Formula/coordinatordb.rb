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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.38/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "11e3a177dd596e8d498231893aa7f063f71070c3d9416ef9a24d484a32f7c851"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.38/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "ac94b219b60390daa039206ff7bad349d88e63b0389fe98765356eff003e64f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.38/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67c0e7dcaf65011d7bd6dcfb0b0035b13fe918f382db6dd1ec414973f6cfb2ed"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.38/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2a878db60fb4d473db47194c550a08943b43917e4daf86b1ad6c5ccbfc026ac"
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
