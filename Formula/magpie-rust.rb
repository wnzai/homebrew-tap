class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.4/magpie-rust-macos-arm64.tar.gz"
      sha256 "56d6be63bfde15cbe0fcff46c724ead64e66850dcc68b591813885c66454f336"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.4/magpie-rust-linux-x86_64.tar.gz"
      sha256 "e41bab5ef21a4f355e1e4c4f9a1f7c031f0c277d18878be946cd0583bb6ea67b"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
