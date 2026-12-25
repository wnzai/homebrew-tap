class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.11/magpie-rust-macos-arm64.tar.gz"
      sha256 "796b6a6bcd2b91c4f8c5601d4822b218570d06ec96519696836dbfa360ec062b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.11/magpie-rust-linux-x86_64.tar.gz"
      sha256 "e1e8541cc0a1cfef3d24bd334317bf6edb8e3fa681b83c8e447e0ddced3c3079"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
