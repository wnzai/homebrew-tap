class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.10.1/magpie-rust-macos-arm64.tar.gz"
      sha256 "5affe579dd27a4f9efd1fed8162c7671647aaf4e465fe0f7c7d6ec0dc6470248"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.10.1/magpie-rust-linux-x86_64.tar.gz"
      sha256 "58c63b8069f1f717c478c1b32fbba63d57fdfe38e571c0b5625b460571bdbec5"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
