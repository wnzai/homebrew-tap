class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.14.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.9/magpie-rust-macos-arm64.tar.gz"
      sha256 "563b99ef621b373886d78e837d55c66fc164fcce42d6d2f1b93656be832426fb"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.9/magpie-rust-macos-x86_64.tar.gz"
      sha256 "5993f7809b8df6b6d346173d9deb367c363fab4bcfdc0ebf027bde43846b7d07"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.14.9/magpie-rust-linux-x86_64.tar.gz"
      sha256 "aabbf0d8e88efef8b5d682d297135ce73ad837b426f82e581232ab8fc8017344"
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
