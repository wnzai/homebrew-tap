class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.0/magpie-rust-macos-arm64.tar.gz"
      sha256 "6815da70656ea711c57258e379fd9e789f7fc797de14d660970d1ddf909a59d3"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.0/magpie-rust-macos-x86_64.tar.gz"
      sha256 "9f78b7e0dab92cee310bbe450df0f846d017fdc77ed11f13f0339caa36f937b6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.0/magpie-rust-linux-x86_64.tar.gz"
      sha256 "9afa54c77aa8422778e0cde2882f46b2a45d83d85202d370d6d4e9439a3be042"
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
