class MagpieRust < Formula
  desc "Pure-Rust 4.7 MiB safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.7.2/magpie-rust-macos-arm64.tar.gz"
      sha256 "2dcc3b1a2ae97def8b31f05ff0368bf30c06e08a5d40ab0eccf7c58f27a3a277"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.7.2/magpie-rust-linux-x86_64.tar.gz"
      sha256 "ea7a5828bba44c8a3dc446146bcdbda15dceab08ebc709659b1b1325b747a61e"
    end
  end

  def install
    bin.install "magpie-rust"
    bin.install "kestrel" if File.exist?("kestrel")
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
