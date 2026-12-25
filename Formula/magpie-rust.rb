class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.10/magpie-rust-macos-arm64.tar.gz"
      sha256 "adc9235972f8ecd181d61ff06fe2903536d2dc898f822592ab3310e19ed931df"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.10/magpie-rust-linux-x86_64.tar.gz"
      sha256 "b50b2e121b188e0bd6e7de4804067330239f25ff3f906f77aeefb9bad13b1747"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
