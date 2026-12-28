class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.5/magpie-rust-macos-arm64.tar.gz"
      sha256 "60202b1d9052f7bf44c5261d155e88f19cf5cb138cb35ee2f7648c7913c4baa3"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.5/magpie-rust-macos-x86_64.tar.gz"
      sha256 "29b57e64e9e9bffbfc07808a74a9e567ba7b30ecf30b5e5cf79b898dc39ea371"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.5/magpie-rust-linux-x86_64.tar.gz"
      sha256 "e6b1edb83d5dec902f387fa5ef0fc739bb3dc0e0ca50d0a9b18595bddf5cb68c"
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
