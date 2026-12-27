class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.2/magpie-rust-macos-arm64.tar.gz"
      sha256 "7c28ceaec1524428ccfe4148e0259c7834a274dd273c3b2a1f14398766add049"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.2/magpie-rust-macos-x86_64.tar.gz"
      sha256 "90a5ebd64b614734000d9e4a41862d455904a8f9cc03561197c4358c60063574"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.2/magpie-rust-linux-x86_64.tar.gz"
      sha256 "ae33d949da53b463962ee82adac8aac3b40731796dc09dfdc80e71098e1090dd"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  def caveats
    <<~EOS
      If a previous magpie-rust background gateway is running, it stays on the older version until restarted:
        magpie-rust down && magpie-rust up
    EOS
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
