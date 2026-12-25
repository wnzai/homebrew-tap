class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.11.0/magpie-rust-macos-arm64.tar.gz"
      sha256 "b248f90b79dc8cb6d3a205b6a72e6312052a772e79751bc9e90a1a7774e919b3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.11.0/magpie-rust-linux-x86_64.tar.gz"
      sha256 "16dd81eea075a880413767d8523641d6e0957eecda2689e1430c7c2817c49f23"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
