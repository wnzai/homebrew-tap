class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.22/magpie-rust-macos-arm64.tar.gz"
      sha256 "b48dc09285498c7a950347fec0d0c4977dfd8c99c045da4af0f549479bb4358b"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.22/magpie-rust-macos-x86_64.tar.gz"
      sha256 "85c735bf3761a5d7bc1275f0eecbf32e2a3e6f2dfbcf7d702ccb56981a55e44a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.22/magpie-rust-linux-arm64.tar.gz"
      sha256 "4d4467265b6cda0d0dfe2658b5d55851e178304c8ef042510035126cf892192f"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.22/magpie-rust-linux-x86_64.tar.gz"
      sha256 "a97d4826be27ef68a7ce51c880cd2f93201001c4b69133133245d173c13476dc"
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
