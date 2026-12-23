class MagpieRust < Formula
  desc "Pure-Rust 4.7 MiB safety gateway for API-key AI coding agents"
  homepage "https://github.com/wnzai/magpie-rust"
  version "0.7.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.7.3/magpie-rust-macos-arm64.tar.gz"
      sha256 "4c78246fd77a44c55f3477a445588dff5e52f79c25be40c06225c725b945197e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wnzai/magpie-rust/releases/download/v0.7.3/magpie-rust-linux-x86_64.tar.gz"
      sha256 "da8ed8f0f49016cf1e42b18408f48478996d9cfae1df69ab7b23e2102af3b553"
    end
  end

  def install
    bin.install "magpie-rust"
    bin.install "kestrel" if File.exist?("kestrel")
  end

  test do
    assert_match "magpie-rust #{version}", shell_output("#{bin}/magpie-rust --version")
  end
end
