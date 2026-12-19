class Devcove < Formula
  desc "Zero-clone local PHP development environment powered by Docker"
  homepage "https://github.com/hailong289/devcove"
  version "26.0.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-apple-darwin.tar.gz"
    sha256 "88fab1d969e0df727a4f0865382809e36514e3f24fed58853cf5ef7cba5da5b4"
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51df49d74ab2a1da9c88c8a78dfe5a0ed34bf691f38536a6ccd08e2cb3525ee8"
    else
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4fb85328dd2e43a3ed90e1defeaff58c6f4deb0aef4505b283667aae8952c61"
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
