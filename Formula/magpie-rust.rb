class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.12.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.2/magpie-rust-macos-arm64.tar.gz"
      sha256 "d7594b2a7e49d372b7c671985ba45f3c958c57c695b5c898c287e06860996ef3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.2/magpie-rust-linux-x86_64.tar.gz"
      sha256 "4b436958380c512a1d8baed731594ede452f57fd8452441dad48a986ea0c56d2"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
