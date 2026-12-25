class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.0/magpie-rust-macos-arm64.tar.gz"
      sha256 "164592364873ca89489ede7b00d26625110e5d3720cac3babd0f5a9edeae12f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.0/magpie-rust-linux-x86_64.tar.gz"
      sha256 "a1c5b8cb49e9597795fcda97a4ab3ffd9e2a85b75f82be2346dbfeeaf4f28825"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
