class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.21/magpie-rust-macos-arm64.tar.gz"
      sha256 "1b4737b836f2c5b1e14243dd1ac20ec2eeda81a7df3a38cdd5eca2a93c85bb28"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.21/magpie-rust-macos-x86_64.tar.gz"
      sha256 "3ecd8616fbe5efd48ec2e14698ed4bde2446c5fd127ecf286617b0cb90dd6475"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.21/magpie-rust-linux-arm64.tar.gz"
      sha256 "779ef37404abb03ac8c835b5ae8df49e0999f01bac5060dad6d711ee2ef4452e"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.21/magpie-rust-linux-x86_64.tar.gz"
      sha256 "f4dafa2e6c038dc1313d924388369709aae36c68f69e4577d544d9842b9edb80"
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
