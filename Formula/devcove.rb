class Devcove < Formula
  desc "Zero-clone local PHP development environment powered by Docker"
  homepage "https://github.com/hailong289/devcove"
  version "26.0.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-apple-darwin.tar.gz"
    sha256 "41e5e6cfbd1c9bd46d1718b4bafc6c3201c51db8e10c5e8e17ff7e455f747a3a"
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b06c063e1df067be186c552f1b2643c76dacf0c6a013a79871998a5f34ab295"
    else
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c6cd7052b5d5b84a3024f09952a8c8a9a7118fc3f03113dd2f47bd6d3e18874"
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
