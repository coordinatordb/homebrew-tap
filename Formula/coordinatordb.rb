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
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.34/coordinatordb-aarch64-apple-darwin.tar.gz"
      sha256 "af9ad1dadf150885f3e26bbd2f9ae9636121825f2c4c5bb00078baec7499e093"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.34/coordinatordb-x86_64-apple-darwin.tar.gz"
      sha256 "43d8316494a80258e7d2de3bb646953c4e2f028400f8ffad36f5a407d796a814"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.34/coordinatordb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2315db6bbc5e30dfc68c307dfbb3ea37a96cc247d632fa76a925d7b4225a5cf2"
    end

    on_intel do
      url "https://github.com/coordinatordb/coordinatordb/releases/download/0.1.34/coordinatordb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec1749c83bba48c2bf7a2f0e556e174a85225710503ad315bff341e258ee3132"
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
