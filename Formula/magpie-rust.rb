class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.12.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.4/magpie-rust-macos-arm64.tar.gz"
      sha256 "6880df79f9b86ed348b2f3e6f63dad03b4b7201ddd0f5fba407c98e23b58c6bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.4/magpie-rust-linux-x86_64.tar.gz"
      sha256 "50d459c55ea68363c706a1aa877ddf7e23529d4d7cfb0b5d123ec034f61ad250"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
