class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.8/magpie-rust-macos-arm64.tar.gz"
      sha256 "d51aead4eae9a054859cbb3c4139db329633572cfe53ec215661db446307db84"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.8/magpie-rust-linux-x86_64.tar.gz"
      sha256 "063982774e6ed97cda5ebaa7333ed9841ecac1a26f223b4f632fbd9f6a5ab0b6"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
