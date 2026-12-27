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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.42/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "0520ff4eb82ff23234547daecf33326cea3dec9fb3ef2cd22ba1763d60ecf18d"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.42/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "3d54cca68856ed9b4d16f6484414a5d2c2648b608335ce66bcf88fcd30a8b632"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.42/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d686baf005ec6ea89581e8c50d1c2f802e33ad7d6fccf8375d6349a1231a402"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.42/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19eda9c16fa558eddb6f2468bfbab87aa777a08f3d80494fd4c2a45e1c27689b"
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
