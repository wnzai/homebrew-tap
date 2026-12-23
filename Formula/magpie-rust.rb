class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.1/magpie-rust-macos-arm64.tar.gz"
      sha256 "10e7a328af97218bd25af6a3cc000e2bd5ee52ca382822a63b92fe793e91ff2d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.1/magpie-rust-linux-x86_64.tar.gz"
      sha256 "5f633417f267ab79d8e360851c7dca3d887be871e88e797b0cac40845df775ea"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
