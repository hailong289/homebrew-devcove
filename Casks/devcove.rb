cask "devcove" do
  version "26.0.0"
  sha256 "3e88f56492c7eef6437d8a80dffe993ef514b39755e8c35999a1b6eb7a060163"

  url "https://github.com/hailong289/devcove/releases/download/v26.0.0/Devcove_#{version}_aarch64.dmg",
      verified: "github.com/hailong289/devcove/"
  name "Devcove"
  desc "Desktop manager for the Devcove Docker PHP development environment"
  homepage "https://github.com/hailong289/devcove"

  depends_on arch: :arm64

  app "Devcove.app"

  caveats <<~EOS
    Devcove.app is currently ad-hoc signed (not notarized by Apple).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/Devcove.app"
  EOS
end
