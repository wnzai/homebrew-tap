class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.7/magpie-rust-macos-arm64.tar.gz"
      sha256 "300f5848827f38ad5f986aa4b397e4cf080eb7a8a1d32f74679a7429b666bdc1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.7/magpie-rust-linux-x86_64.tar.gz"
      sha256 "92107df6191070c3453619a470b7ebc2164f2479fdd9e6550438c70402443205"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
