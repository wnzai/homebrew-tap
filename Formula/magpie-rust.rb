class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.17/magpie-rust-macos-arm64.tar.gz"
      sha256 "52c02c84dff6777c98cbbcbb13a319d66f6c1c19d3db805ee36401cb6123e0a9"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.17/magpie-rust-macos-x86_64.tar.gz"
      sha256 "d1580e96ceb5d957b78f66905dde53cd078d0a9b8c0c1c00e1beaf7c34e91de1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.17/magpie-rust-linux-arm64.tar.gz"
      sha256 "2e27f8ad774599dce87a31760b91e7a1bbd53526d362b35082e488065c83adf5"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.17/magpie-rust-linux-x86_64.tar.gz"
      sha256 "7bde99a3a2b7c64ffaab47d5b7435c1cdd48a581d09840992068ece3a0870800"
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
