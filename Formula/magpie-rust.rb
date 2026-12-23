class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.0/magpie-rust-macos-arm64.tar.gz"
      sha256 "85f81e15ebbb138cf25045bc272bac05069d0b1c1b1f3e0f5fdbeb1fa2f33006"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.0/magpie-rust-linux-x86_64.tar.gz"
      sha256 "06015a0bebe4e1c1b0a4be94ee6d77a51c60357a9b5fc7195049e1c076c24f9e"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
