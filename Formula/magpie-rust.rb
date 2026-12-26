class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.1/magpie-rust-macos-arm64.tar.gz"
      sha256 "b9866fb16bec168f7a96b9a5c5a5b78a31dd3e51198182b070b09f24d92bdfcc"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.1/magpie-rust-macos-x86_64.tar.gz"
      sha256 "3b31e6f4422d10ebec439dddede7fae11f15542657ccba726f4d493e87f6ef8c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.1/magpie-rust-linux-x86_64.tar.gz"
      sha256 "a66a0423ba3f4c099fc1bdd87dd5910478ef6e96fd1a445cbb416aa3c07ebe82"
    end
  end

  def install
    bin.install "magpie-rust"
  end

  def caveats
    <<~EOS
      If a previous magpie-rust background gateway is running, it stays on the older version until restarted:
        magpie-rust down && magpie-rust up
    EOS
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
