cask "quotabar" do
  version "1.0.1"
  sha256 "0f51504b637bb06e04b2118154d70e9aebafc758fc96a6bf8808121b80ac759f"

  url "https://github.com/mryoshq/quotabar/releases/download/v#{version}/QuotaBar-#{version}-arm64.dmg"
  name "QuotaBar"
  desc "Native macOS menu bar tracker for Claude Code and Google Antigravity quotas"
  homepage "https://github.com/mryoshq/quotabar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "QuotaBar.app"
  binary "#{appdir}/QuotaBar.app/Contents/MacOS/quotabar-cli"

  zap trash: [
    "~/Library/Application Support/QuotaBar",
  ]

  caveats <<~EOS
    QuotaBar is open-source and ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks first launch, clear the quarantine attribute once:
      xattr -dr com.apple.quarantine /Applications/QuotaBar.app

    To enable live zero-token-burn Claude Code quota streaming, open QuotaBar -> Settings -> Install Bridge
    (or run `quotabar-cli install-claude-hook`).
  EOS
end
