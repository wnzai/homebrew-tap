class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.5/magpie-rust-macos-arm64.tar.gz"
      sha256 "178bb533d5103bb1752178f74ce2ec4bf2e46c79b8b3db418230a55fac32cf03"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.5/magpie-rust-linux-x86_64.tar.gz"
      sha256 "f1084a824dbf985d894f088ad8a3106e90a6b7df2b10ba9025735e50451105ba"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
