class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.0/magpie-rust-macos-arm64.tar.gz"
      sha256 "f0a65537c9bfac8a65e96c44e010583d584e3913d6119d4491312d605e15327a"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.0/magpie-rust-macos-x86_64.tar.gz"
      sha256 "04ec67a387b6ec228f33538aaed1489fdc924e17b307950e5494ed144187be0c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.0/magpie-rust-linux-x86_64.tar.gz"
      sha256 "43a76ee264e4a62dce6151c613875024a7ec8164f651fe1c270d4d92ad285fc1"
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
