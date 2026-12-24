class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.6/magpie-rust-macos-arm64.tar.gz"
      sha256 "27a00c6473212c5ff55fe69d93c034a0f03de2c06af5c625ab11b8facc0d78c7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.6/magpie-rust-linux-x86_64.tar.gz"
      sha256 "de13a3213cd072424c33596cc0c55dd95de359ae7142dacc0d19f8507a84e218"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
