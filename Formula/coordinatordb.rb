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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.49/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "d0baec79cf87bd0cf5c5307f6670d5203545ff4972e1453f17854481d5352db4"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.49/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "f797842e3a351b33d957bfcd6815af81cd3442f29df74382a0d7632c4b9fe125"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.49/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ad8d40696438df7fa95f90907810a059fcabca5d719f5252a2d5a4290177797"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.49/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bdd9c26913c8823c605d948b81af07aeda8d99fdba11bb051ccff09f10b54f6"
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
