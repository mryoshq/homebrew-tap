cask "vitals" do
  version "1.0.0"
  sha256 "b21374d0c0507a6956516a5efd6d6255192c0523e635e06858fdca2a085f128d"

  url "https://github.com/mryoshq/vitals/releases/download/v#{version}/Vitals-#{version}-arm64.dmg"
  name "Vitals"
  desc "Lean, native macOS menu bar hardware monitor with active SMC fan control and curves"
  homepage "https://github.com/mryoshq/vitals"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Vitals.app"

  zap trash: [
    "~/Library/Application Support/Vitals",
    "~/Library/Preferences/com.mryoshq.vitals.plist",
  ]

  caveats <<~EOS
    Vitals is open-source and ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks first launch, clear the quarantine attribute once:
      xattr -dr com.apple.quarantine /Applications/Vitals.app

    Passive CPU, GPU, RAM, temperature, and fan RPM monitoring needs zero special permissions.
    Active fan speed and sensor-based fan curve control installs a local SMC helper on demand.
  EOS
end
