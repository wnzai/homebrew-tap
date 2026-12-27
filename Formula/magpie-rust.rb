class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.1/magpie-rust-macos-arm64.tar.gz"
      sha256 "438c113685a5410e880f51eb34dddd5eb3f9d221f3dc8d15dbb4d45cf98164c5"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.1/magpie-rust-macos-x86_64.tar.gz"
      sha256 "16660940f3b4055884c565e68f2b948fc4c0ce934e97501d0d1fa3ba117ae51f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.1/magpie-rust-linux-x86_64.tar.gz"
      sha256 "63deb6124237e1430bcf2a4ae4ab14b57577257dc971cdca8efe2bba7a62b6a4"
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
