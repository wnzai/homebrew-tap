class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.14/magpie-rust-macos-arm64.tar.gz"
      sha256 "a5ba981d9c348791bcdb6ce0fe39cbe1106ac8b7b1ab0ae71dab36aae1839e47"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.14/magpie-rust-macos-x86_64.tar.gz"
      sha256 "a97567eb7c1225555565e7f8e21f2019e20fc15b74d00f827f2a02a15245ccd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.14/magpie-rust-linux-arm64.tar.gz"
      sha256 "0121ef322d885903d2f858f953c216e56259082fc6b351efbef2a3ac6a924c6c"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.14/magpie-rust-linux-x86_64.tar.gz"
      sha256 "da7b237ca08e242964a6963009fb050c550df30081ac74f664a6b015ce01b8a2"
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
