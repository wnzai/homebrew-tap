class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.13.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.2/magpie-rust-macos-arm64.tar.gz"
      sha256 "cb76a8ea34e94b384850f379a353a7b82e66f12d1dd4b0827142647d58401c3d"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.2/magpie-rust-macos-x86_64.tar.gz"
      sha256 "00847696a9fc21e50c7e398e37e0144af8dbf4873c97cab55883a95cc1d1a2f7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.2/magpie-rust-linux-x86_64.tar.gz"
      sha256 "14673edceceabc835636d9642cf264aeb664d5a38580b6d096c46b136998ed74"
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
