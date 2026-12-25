class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.9/magpie-rust-macos-arm64.tar.gz"
      sha256 "64e2e45af9038399ba0848f4b1e51eb359bad61bad406082827dbdb1b4d00e46"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.9/magpie-rust-linux-x86_64.tar.gz"
      sha256 "9aa35946e79411170925dc20d02fb166f477f8b9e77341d91de4b81d8fa5f472"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
