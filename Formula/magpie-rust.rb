class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.3/magpie-rust-macos-arm64.tar.gz"
      sha256 "9af8347d39fbd85e59c30062e8ca61c9a71be11eb30d8f2e00fa6acb6b5b6f8d"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.3/magpie-rust-macos-x86_64.tar.gz"
      sha256 "ab585d3cb7963190dc0293fbd3b5eda49c9e3bc6dc183381f8c0ca908a4e163a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.3/magpie-rust-linux-x86_64.tar.gz"
      sha256 "ce6fd52d8682c5ad5ec8e66ad1f16c484180be250780f8483a40c110ddef75ed"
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
