class MagpieRust < Formula
  desc "Pure-Rust 4.7 MiB safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.8.1/magpie-rust-macos-arm64.tar.gz"
      sha256 "aba3e4e76f40ff88d636da148b7d968a456412e7dd01e949206f538c0871ea84"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.8.1/magpie-rust-linux-x86_64.tar.gz"
      sha256 "27dc8fe5444e5bac5ebd30bbd43c3bc2630362191b6d2c635b7b5ee8a399fea2"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
