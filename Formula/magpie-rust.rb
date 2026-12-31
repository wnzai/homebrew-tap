class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.13/magpie-rust-macos-arm64.tar.gz"
      sha256 "9f868ab77498f633dee667fbefad6c7848a9db767ae0b259a658c9a144fd410c"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.13/magpie-rust-macos-x86_64.tar.gz"
      sha256 "ba0d1229b86db1b3cfa225b71187ead30c5a6f6c5b6fe6627b2cd4f1c8822b61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.13/magpie-rust-linux-arm64.tar.gz"
      sha256 "9e923c1addbecc6639ca4bc6f2107d959ac08d045964c36b7ce38989c956936b"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.13/magpie-rust-linux-x86_64.tar.gz"
      sha256 "29d3ec43c6bd46b7ff333b8c16e7674b6a1bd5e7f68f128694c40f79756176d4"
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
