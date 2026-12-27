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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.41/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "1a44edb3b71e8ed455afd23130ae709dae606cd1e73b7154830103e55b1fec73"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.41/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "af95a73af807202c7b29f915d12c2f4185e2367674cc10d06e91f02d49363afa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.41/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "33c493d78586667837aaf7eed76f0e7cb6df461342b459483367fe871e5b4378"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.41/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9ff856590f49fef13ace1f780fc052e8411c7998d330c84a4240d8e97470bea"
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
