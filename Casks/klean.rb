cask "klean" do
  version "1.1.0"
  sha256 "ed95cb71acd62ed570fb2c49c03ebe96b88ecad92202aaf7c4eba866f12f3133"

  url "https://github.com/mryoshq/klean/releases/download/v#{version}/Klean-#{version}-arm64.dmg"
  name "Klean"
  desc "Lean, native macOS menu bar manager with 3-tier controls and floating Klean Bar"
  homepage "https://github.com/mryoshq/klean"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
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
