class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.8/magpie-rust-macos-arm64.tar.gz"
      sha256 "4038eef164c7e40c124f7a588eae1ee30c1de203421efde43653a9ceedc70060"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.8/magpie-rust-macos-x86_64.tar.gz"
      sha256 "b5f235fa8544e765b2fe5c29fab127fd855ea9e8eed72bafc922e4ed39c01f66"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.8/magpie-rust-linux-x86_64.tar.gz"
      sha256 "4415cd01a878db326a1f5d620d982a95b8c7e14d70a3ad6e9c527e1b7dea1811"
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
