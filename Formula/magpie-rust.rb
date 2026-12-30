class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.7/magpie-rust-macos-arm64.tar.gz"
      sha256 "fca30dfa221785e14f5a827d43cdbbd8bee5c5bdc3a3fc58dcf753da83d05851"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.7/magpie-rust-macos-x86_64.tar.gz"
      sha256 "92b7fc41677cbdfbefdf2ca6f41fc611c18f76c4c902a483e0b1f8bb4609cd39"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.7/magpie-rust-linux-x86_64.tar.gz"
      sha256 "0d5cd2a752311f8fe9faed085d7d1b600b9f26be73fb50d90f7ef8be72891c53"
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
