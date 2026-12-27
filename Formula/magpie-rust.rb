class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.13.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.3/magpie-rust-macos-arm64.tar.gz"
      sha256 "f63879a382b4456f2e86fbb51b4c9203c0db75d0ce1d9bbf8e33f7ee355e26f1"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.3/magpie-rust-macos-x86_64.tar.gz"
      sha256 "ba1ffcd300f6d77a25c18fb0db0fb10b515d2d8709c0705396c388f3fb59da0c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.3/magpie-rust-linux-x86_64.tar.gz"
      sha256 "eea51a736875aadce03a6324b9aba90b155fb11d114e1d2951ff99685a8f4795"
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
