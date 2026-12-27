class MagpieRust < Formula
  desc "Pure-Rust safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.13.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.4/magpie-rust-macos-arm64.tar.gz"
      sha256 "b35b564deaa5612b6f7837946068520e362c17966c87219b1aa8038c9b852e7e"
    end
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.4/magpie-rust-macos-x86_64.tar.gz"
      sha256 "6a9032c473a6055e38fce03d1b22abd1714162b15ea6624a270cc0e82acd73d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.13.4/magpie-rust-linux-x86_64.tar.gz"
      sha256 "c70df29e182d975abd417c2d804323d1c1e5cd14ec5f807398768efdcadbb84d"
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
