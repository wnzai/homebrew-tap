class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.11/magpie-rust-macos-arm64.tar.gz"
      sha256 "0efa49eba4965329cd7b53eb2d199d125ac133ef2a7b3815a3ba015248aa2a54"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.11/magpie-rust-macos-x86_64.tar.gz"
      sha256 "186ea5e17609cfcb269cae0936faf1b1161081d6eb40a26a07cff3508fdda75f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.11/magpie-rust-linux-arm64.tar.gz"
      sha256 "262f35bfe00ce05d6359e547ac8e89f20ad429e6744bcff1139b548362d9211c"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.11/magpie-rust-linux-x86_64.tar.gz"
      sha256 "a35faeeda56eb92ef11d89c96fd4e141cb86fbf5e75403b8af5391df13979676"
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
