cask "devcove" do
  version "26.0.0"
  sha256 "10a9725492e6a52de220a29758f049ebc16a2c8ff286f93308e0f6521d80c82c"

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
