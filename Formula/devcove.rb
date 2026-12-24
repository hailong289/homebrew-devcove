class Devcove < Formula
  desc "Zero-clone local PHP development environment powered by Docker"
  homepage "https://github.com/hailong289/devcove"
  version "26.0.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-apple-darwin.tar.gz"
    sha256 "c8784c1c19f29a75993cb8547f50cff7b999f7a42d7edffd5ee9db854aff243c"
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "149b3271778f8e5872d6fbc441b5aac47c4993be7f865a517a4d99da1c7e9a84"
    else
      url "https://github.com/hailong289/devcove/releases/download/v26.0.0/devcove-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "75f2dcc37b55eaf942ede48d8ae416589cb02968a10ac70016098d626cc82a7d"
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
