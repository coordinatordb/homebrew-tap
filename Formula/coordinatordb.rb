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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.30/coordinator-db-aarch64-apple-darwin.tar.gz"
      sha256 "57f9951ee137a357334fdedc4dc529ffc670aa6b9c3ab0db9e28158531312800"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.30/coordinator-db-x86_64-apple-darwin.tar.gz"
      sha256 "3bb81bdea3a7558e09a42aa3e88a0fcad7d21a9876f9c515fc8257fd648ce4a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.30/coordinator-db-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2854d894f8a4a59f4a3194ed597d361630c652a78f147f15a37b7ce02a67e94c"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.30/coordinator-db-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "13910b07af1d004199b13ad1a131698602457002375fcf80f7a8589225d7fa5d"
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
