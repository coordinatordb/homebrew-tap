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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.37/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "d97af8bf52caee0291c6213d651e9e44fe630ef6f4b871c58e0d57481dd817c4"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.37/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "892ebc8266840f9f5c0aba7637687951f626ac6f626cb4427819b5a0735cc67e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.37/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8c599e195854fdc1d7572b4df5afcbce30719275cbc747f0fbdf0e172e03f89"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.37/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9f31aeaa0fc5169e3557bfd1f1203c89c53525f6d749405e073697c74bb10f9"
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
