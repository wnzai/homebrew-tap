class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.2/magpie-rust-macos-arm64.tar.gz"
      sha256 "ef8e9f0a8b1dc83ed190a7e746e2664e170bd5a701b5f382bf72da45e446b49c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.9.2/magpie-rust-linux-x86_64.tar.gz"
      sha256 "af7c746ff6108056de4682011d14ad737c97a253c1e23d3c9df8add1949321c9"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
