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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.36/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "5095a2bd675fefac6d5d3d61c9ef059fd289cb8a68758c7844d7302de10e8606"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.36/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "4789ca4250d91d1d561e521fb3c90327104ed581d9b6718d8046f76e8bef932f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.36/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82ff7389c36a2fb9402283b7c9eded8f2a879613e2e8acaf984aefd1cfeafa10"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.36/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e1c4cabb4a64a3df83d18c0855d0968b59ff3318e16e6c7f8318b2bc9c48134"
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
