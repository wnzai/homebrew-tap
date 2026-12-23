class MagpieRust < Formula
  desc "Pure-Rust 4.7 MiB safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.7.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.7.4/magpie-rust-macos-arm64.tar.gz"
      sha256 "e016ec62a5aea611b31d9c4ca97284dd76fbb4032d2af09720dbb2d3fd489eba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.7.4/magpie-rust-linux-x86_64.tar.gz"
      sha256 "a8900f112fd62056618fbc2c107ac8f58e68bb881f836c6aee914920b7deabe1"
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
