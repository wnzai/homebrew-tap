class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.23/magpie-rust-macos-arm64.tar.gz"
      sha256 "f0a5c4dfaa95c826061b0a657db35ca0c6f27daa9652c3671d69e8b55e44f35a"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.23/magpie-rust-macos-x86_64.tar.gz"
      sha256 "838e891155990776cc0b5af20493639989bff70a99ac21af3e03e34e58dc4cf9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.23/magpie-rust-linux-arm64.tar.gz"
      sha256 "982343d1fc7f4cb31d4e19b87e15ac09f968c36e525bff10fc6d386889b29c98"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.23/magpie-rust-linux-x86_64.tar.gz"
      sha256 "076304b5c721065cb1b80687b1687721fde550aa1ff47e834bea2f51bed3537c"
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
