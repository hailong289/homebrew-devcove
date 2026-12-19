class Devcove < Formula
  desc "Zero-clone local PHP development environment powered by Docker"
  homepage "https://github.com/hailong289/devcove"
  version "26.0.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-apple-darwin.tar.gz"
    sha256 "ee7bf5f5496d11e7426de8576cdd41ebf5932d33d8a13234bbbee04981e84dae"
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6615ee568d268d54c16c5b99d76db63c48bed16025bf5bb7d054cb514571db84"
    else
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8b371b1defedf6df7e75dc9a8169e1f38295041612b93c5bf0a847f8d0dfa2c"
    end
  end

  def install
    bin.install "devcove"
  end

  def caveats
    <<~EOS
      Devcove requires Docker (Docker Desktop, OrbStack, Colima, or Docker Engine).
      Initialize your PHP projects folder and start Server Manager:
        devcove init /path/to/your/projects
        devcove up
    EOS
  end

  test do
    assert_match "devcove #{version}", shell_output("#{bin}/devcove version")
  end
end
