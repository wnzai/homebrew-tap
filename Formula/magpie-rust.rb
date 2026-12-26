class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.12.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.5/magpie-rust-macos-arm64.tar.gz"
      sha256 "79cfdf8b1de3214d1a2b38e3c13585aa58f22f3fd220dd4679d2c85b99fca308"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.5/magpie-rust-linux-x86_64.tar.gz"
      sha256 "2494bf6aa5b866406d07f9ada3016c697842b29d03e2b5e554a39715585e90c6"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
