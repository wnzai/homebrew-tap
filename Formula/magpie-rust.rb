class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.12/magpie-rust-macos-arm64.tar.gz"
      sha256 "52a60bcf5facd948e7c604c7b57f44907a2ab2c3adf4129a1e4b01401b7829f4"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.12/magpie-rust-macos-x86_64.tar.gz"
      sha256 "5ac049333cf035996430ac5f8ab8103377dd83172f36ae8e1f2d604495875e13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.12/magpie-rust-linux-arm64.tar.gz"
      sha256 "8a82cbde8c0b73f3a8098c61d352d1595dc749a1eea031b03c58dcfccfad9f0c"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.12/magpie-rust-linux-x86_64.tar.gz"
      sha256 "4851f5313179ccdc30fc4b880f719458a9cf1802bd9b9a1ecd290202e87ce3e2"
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
