class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.6/magpie-rust-macos-arm64.tar.gz"
      sha256 "c3f68b7e060b15ba4f667a5f4f669016b722333430699d8ed35c9e75524d34d8"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.6/magpie-rust-macos-x86_64.tar.gz"
      sha256 "c2ea1bf8cfee9e8059f318361da1ba35c451373e7f7ce7821aae7360fde0159b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.6/magpie-rust-linux-x86_64.tar.gz"
      sha256 "1735ed539cdcb40fc4017fa93171da47b0c38798a26e447e54b7ba969ad9e1d0"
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
