class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.12.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.7/magpie-rust-macos-arm64.tar.gz"
      sha256 "e3e427f6af0100a001354c6fcb55f936927be749e7cced44217f347f42a55e4c"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.7/magpie-rust-macos-x86_64.tar.gz"
      sha256 "f1462afe0712fda09e912efe1adb419f64a68f3b85d16aaa6bfc6027ee2598b0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.12.7/magpie-rust-linux-x86_64.tar.gz"
      sha256 "6a5481ac6fa03f034cb0a154fcbb31c7b429c310c20fabc0637fcaa4a26d6581"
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
