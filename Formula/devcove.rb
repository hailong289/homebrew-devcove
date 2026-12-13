class Devcove < Formula
  desc "Zero-clone local PHP development environment powered by Docker"
  homepage "https://github.com/hailong289/devcove"
  version "26.0.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-apple-darwin.tar.gz"
    sha256 "739fa7dc500c9b0ece89038c830786e55e5bcbdbcdef2e75320eed2a9406bf84"
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cdf81f4df3a2c8b4a65a55466911bcf59bbe2031f50c16aa615fc9379e4c96a7"
    else
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4aa6b83b64c5f19b6af3f7fe2a775a14dc7d53975d0a97c51287a3041c8fd4ff"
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
