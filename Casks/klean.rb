cask "klean" do
  version "1.0.0"
  sha256 "9096113ab6d89e30c9832b17f1a97f630ceabe20ff51971af1e40bd9d76d2306"

  url "https://github.com/mryoshq/klean/releases/download/v#{version}/Klean-#{version}-arm64.dmg"
  name "Klean"
  desc "Lean, de-bloated macOS menu bar manager forked from Ice"
  homepage "https://github.com/mryoshq/klean"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Klean.app"

  zap trash: [
    "~/Library/Preferences/com.mryoshq.klean.plist",
  ]

  caveats <<~EOS
    Klean is open-source and ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks first launch, clear the quarantine attribute once:
      xattr -dr com.apple.quarantine /Applications/Klean.app

    Klean requires Accessibility permission (and optional Screen Recording for Klean Bar previews).
  EOS
end
