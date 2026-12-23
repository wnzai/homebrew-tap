class MagpieRust < Formula
  desc "Pure-Rust 4.7 MiB safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.8.0/magpie-rust-macos-arm64.tar.gz"
      sha256 "6e48e056609ea52525bbd39d6af67b32ee393306731553d1f301a6ee1e489674"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.8.0/magpie-rust-linux-x86_64.tar.gz"
      sha256 "fe95e5e32bc36518b9bcc8b9a927b8d4949d44306e487f6c9997bb53cbd783dc"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
