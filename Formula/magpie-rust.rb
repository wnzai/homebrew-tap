class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.19/magpie-rust-macos-arm64.tar.gz"
      sha256 "453d956f8b2ed0624ff96565fe5f4784e80a70f3ba99f01917d60a81dba4c62e"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.19/magpie-rust-macos-x86_64.tar.gz"
      sha256 "6a12b4b39ecf609d48fe705d25c359fc0c634c43f5b1bd862bfb5773f5454f68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.19/magpie-rust-linux-arm64.tar.gz"
      sha256 "f88bd6a03df759d26fab5770986d32dd7ec49bf7d64a6fcac3560cb1f0ba7201"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.19/magpie-rust-linux-x86_64.tar.gz"
      sha256 "1c7771feaf29607da93738f451657b9d76f379cb7d54360e368233171edb1bb6"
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
