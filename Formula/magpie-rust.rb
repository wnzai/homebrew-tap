class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.12.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.3/magpie-rust-macos-arm64.tar.gz"
      sha256 "6d1d970ab492681cf508452d80d65215ea10a144a174497930fbb77888198092"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.3/magpie-rust-linux-x86_64.tar.gz"
      sha256 "8e5dcafc8a822523df0f899ae1df0f2dbc0f5c37876070b02bca761f9714af09"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
