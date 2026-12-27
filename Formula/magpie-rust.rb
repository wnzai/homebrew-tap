class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.13.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.5/magpie-rust-macos-arm64.tar.gz"
      sha256 "2b2463ab52e0a68287a25bc9c4e3210388e26363d75cf164868452133a20a128"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.5/magpie-rust-macos-x86_64.tar.gz"
      sha256 "9595430c0d2eb5bffccd71cf0c560d366969e19a0b1abebe3bc853764e38748b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.5/magpie-rust-linux-x86_64.tar.gz"
      sha256 "58144fd90eeef9f0075e305d4affd4107b6c0ca7ca2431396d27b70d3e7937ac"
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
