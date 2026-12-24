cask "vitals" do
  version "1.1.0"
  sha256 "cbb1ab2a4fb9448e489e1c9de41019b33e623fbe9905cad3b9838d0c8a1f3ad5"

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
