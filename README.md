# Homebrew Tap (`mryoshq/homebrew-tap`)

Personal Homebrew tap for native macOS utilities.

## Available Casks

| Cask | Description | Requirements |
| :--- | :--- | :--- |
| [`klean`](https://github.com/mryoshq/klean) | Lean, native macOS menu bar manager with 3-tier controls and floating Klean Bar | macOS 14+ (Apple Silicon) |
| [`quotabar`](https://github.com/mryoshq/quotabar) | Native macOS menu bar tracker for Claude Code and Google Antigravity quotas | macOS 14+ (Apple Silicon) |
| [`vitals`](https://github.com/mryoshq/vitals) | Lean, native macOS menu bar hardware monitor with active SMC fan control and curves | macOS 14+ (Apple Silicon) |

## Install

```bash
brew tap mryoshq/tap
brew install --cask klean
brew install --cask quotabar
brew install --cask vitals
```

Or in one command:

```bash
brew install --cask mryoshq/tap/klean
brew install --cask mryoshq/tap/quotabar
brew install --cask mryoshq/tap/vitals
```

If Homebrew prompts about untrusted third-party taps, trust it first with `brew trust mryoshq/tap`.

## Upgrade & Uninstall

```bash
brew upgrade --cask klean quotabar vitals
brew uninstall --cask klean quotabar vitals
```

## Note on Gatekeeper

Apps in this tap are open-source and ad-hoc signed. If macOS Gatekeeper flags first launch after installation:

```bash
xattr -dr com.apple.quarantine /Applications/Klean.app /Applications/QuotaBar.app /Applications/Vitals.app
```
