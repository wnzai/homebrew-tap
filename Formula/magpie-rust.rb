class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.16/magpie-rust-macos-arm64.tar.gz"
      sha256 "f4483018558337990bc3ea7f2d6e1201835421c4ec9c3b038d0070e5426be3d3"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.16/magpie-rust-macos-x86_64.tar.gz"
      sha256 "461c56ba0e2ea3182d4a280f63e276193b3ee3a8ea6a6803a1d6065ea4b1f3ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.16/magpie-rust-linux-arm64.tar.gz"
      sha256 "2fc66efa102c50c6fdb48a80e1aa0d6ca51fd1486ac1525a1f4898b90889aac8"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.16/magpie-rust-linux-x86_64.tar.gz"
      sha256 "df3f07f13295e055b9902c0e815485efe4f4471cf02f08e2cd7b410dddbf510d"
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
