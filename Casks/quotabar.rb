cask "quotabar" do
  version "1.1.0"
  sha256 "c5a6b83006800eda6650e94db6ecb2b55110acfb37bc5329ae804b638444fced"

  url "https://github.com/mryoshq/quotabar/releases/download/v#{version}/QuotaBar-#{version}-arm64.dmg"
  name "QuotaBar"
  desc "Native macOS menu bar tracker for Claude Code and Google Antigravity quotas"
  homepage "https://github.com/mryoshq/quotabar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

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
