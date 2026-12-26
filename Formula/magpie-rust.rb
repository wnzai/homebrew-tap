class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.12.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.6/magpie-rust-macos-arm64.tar.gz"
      sha256 "c9bc5e96fa880d7b39d6fdd17dc7b75429fecd31ae130e0829fd31ea89641b84"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.6/magpie-rust-macos-x86_64.tar.gz"
      sha256 "9713fe1d14975304a6019ae8f3f9f9ef74374f963e3a9dc8f14a9a68fd9ee386"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.6/magpie-rust-linux-x86_64.tar.gz"
      sha256 "5971ee147b9d1cfef1522fae9a56e5b00e06043780c8acabc21551053a3d28ad"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
