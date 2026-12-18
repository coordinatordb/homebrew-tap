class Coordinatordb < Formula
  desc "High-performance single-binary columnar SQL database"
  homepage "https://coordinatordb.com"
  version "0.1.21"
  license "Elastic-2.0"

  livecheck do
    url "https://github.com/coordinatordb/coordinatordb"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/#{version}/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "379d7cd42b94738e06612fddc0a30ecb5ba37418214875717a744ef18702e3b6"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/#{version}/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "24dcd1834bef58dcdf314595cd4014b8b78831e7a4611074f89a94a0f9a86670"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/#{version}/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f60769d8db5c11a917e3de62c2a8dc44f3326f351fa120d1365e6010b7e05f3a"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/#{version}/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "107bed2cf46c69fc1e08b629e1ae739c27ad3ec8cec1a4390d62f105a4d1ded2"
    end
  end

  def install
    bin.install "coordinator-db"
  end

  def caveats
    <<~EOS
      The CoordinatorDB executable is installed as `coordinator-db`.
      Background service data is stored in #{var}/coordinatordb.

      Connect via CLI or open the Browser Playground:
        coordinator-db client
        http://127.0.0.1:24702/play
    EOS
  end

  service do
    run [opt_bin/"coordinator-db", "serve", "--path", var/"coordinatordb"]
    keep_alive true
    working_dir var/"coordinatordb"
    log_path var/"log/coordinatordb.log"
    error_log_path var/"log/coordinatordb.err.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coordinator-db --version")
    system bin/"coordinator-db", "init", "--path", testpath/"db"
    assert_path_exists testpath/"db/config.xml"
  end
end
