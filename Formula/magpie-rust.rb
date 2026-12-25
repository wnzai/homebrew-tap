class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.10.0/magpie-rust-macos-arm64.tar.gz"
      sha256 "f976a4f4bb47a4ad994762b953318f0c00b28d3568683a644fe72dfe7d448c12"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.10.0/magpie-rust-linux-x86_64.tar.gz"
      sha256 "847b4fe6dc318c32e8c22e2fce55c9d6e6ef35df4e974275ab34615448c607c9"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
