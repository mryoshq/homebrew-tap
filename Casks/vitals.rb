cask "vitals" do
  version "1.2.0"
  sha256 "d00c0726d345b27f14b4d830e9d0ce4f9444c1a2cef700671bdb74bed46f35cf"

  url "https://github.com/mryoshq/vitals/releases/download/v#{version}/Vitals-#{version}-arm64.dmg"
  name "Vitals"
  desc "Menu bar hardware telemetry monitor with active SMC fan control and curves"
  homepage "https://github.com/mryoshq/vitals"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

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
