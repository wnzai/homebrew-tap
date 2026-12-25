class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.13/magpie-rust-macos-arm64.tar.gz"
      sha256 "7e7170b947413501121ba2cf1f28f568c8bba6166bd22c5a2d42588f9a5e76ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.13/magpie-rust-linux-x86_64.tar.gz"
      sha256 "af835fb6916d67c02bfb7bd8c7f6c8fda396a55f014d02ee20c078a51367d5cc"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
