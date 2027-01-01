class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.18/magpie-rust-macos-arm64.tar.gz"
      sha256 "3e58432aad60026b20dcf2df86da83ec90ee5665455a8c85e63e0c2c3cd3a028"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.18/magpie-rust-macos-x86_64.tar.gz"
      sha256 "4bb9c65269686b26c5756df6a576b8dbac60e98602f21318a18bebcab85b1743"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.18/magpie-rust-linux-arm64.tar.gz"
      sha256 "62856aa3a50fa7d3668ba20530e9db0a319866ab7f0eb33adfdc2e450109fac3"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.18/magpie-rust-linux-x86_64.tar.gz"
      sha256 "2b43dbf67b530903456d3185a1e95f82347ad3ec671229c748cc287882f6237c"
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
