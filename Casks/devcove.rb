cask "devcove" do
  version "26.0.0"
  sha256 "200a52f6f3ad980bb15015f1ccf101d26b7823c30d6899dd57d1a3cb5e0c6a4a"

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
