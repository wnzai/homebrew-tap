class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.15/magpie-rust-macos-arm64.tar.gz"
      sha256 "970a9bdfa66b869cceef59ae1b5ac872c0fd72eadbd7a9d1448d1b97a7e6bb77"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.15/magpie-rust-macos-x86_64.tar.gz"
      sha256 "92237c18f0d1ef1c75275386114e5bd7872408a2f1a150de90c4ed21370ff582"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.15/magpie-rust-linux-arm64.tar.gz"
      sha256 "a75ae8175aae987d9429efcaf455dde98c1e6d10db5192809e57c531a101593b"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.15/magpie-rust-linux-x86_64.tar.gz"
      sha256 "4a6da01170f54b47e39120300b4231f9deb6cea91a41ce8f25a5e56dafa21d70"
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
