class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.1/magpie-rust-macos-arm64.tar.gz"
      sha256 "7d43d67507e7fb55533e219c6dc898c018b8cb67835f74c1c4ac4dc32ea9f359"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.1/magpie-rust-linux-x86_64.tar.gz"
      sha256 "f8395421608e8b4ab00e6b984a46d69cbaec694ffd6cab739dd77a88edcaf286"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
