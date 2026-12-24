class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.3/magpie-rust-macos-arm64.tar.gz"
      sha256 "af7570cf5733d3799d8cb4e345cc617d117b3490da58872a979f2dea616e87a7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.3/magpie-rust-linux-x86_64.tar.gz"
      sha256 "9abc1b01df2a8eec68800e4e7bc14e9e9bea7007992a958da9b8fb672529a0b1"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
