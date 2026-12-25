class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.12/magpie-rust-macos-arm64.tar.gz"
      sha256 "78af2467aba5112bfe7fd3a2c81a3636bc7499e0169b1095ab64c8e91fd585f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.12/magpie-rust-linux-x86_64.tar.gz"
      sha256 "88b1dc60934e001ec4eb707f3a6736813379cb4ca41130d74dcd0905e235004d"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
