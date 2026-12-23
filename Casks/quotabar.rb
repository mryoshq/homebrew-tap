cask "quotabar" do
  version "1.0.0"
  sha256 "b92077f91de5a9cb218f5c92d9882baf75b0fbf0739d90cc94f3272f9c08c4c7"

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
