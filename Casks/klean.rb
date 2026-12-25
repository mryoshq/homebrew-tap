cask "klean" do
  version "1.2.1"
  sha256 "7a7b66ef54e62a95967c74658b7c5700daa59ad5d4bb49ed4299ebc0d9f44147"

  url "https://github.com/mryoshq/klean/releases/download/v#{version}/Klean-#{version}-arm64.dmg"
  name "Klean"
  desc "Lean, native macOS menu bar manager with 3-tier controls and floating Klean Bar"
  homepage "https://github.com/mryoshq/klean"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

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
