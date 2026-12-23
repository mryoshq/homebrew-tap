# Homebrew Tap (`mryoshq/homebrew-tap`)

Personal Homebrew tap for native macOS utilities.

## Available Casks

| Cask | Description | Requirements |
| :--- | :--- | :--- |
| [`klean`](https://github.com/mryoshq/klean) | Lean, de-bloated macOS menu bar manager forked from Ice | macOS 14+ (Apple Silicon) |

## Install

```bash
brew install --cask mryoshq/tap/klean
```

Or tap once and install:

```bash
brew tap mryoshq/tap
brew install --cask klean
```

## Upgrade & Uninstall

```bash
brew upgrade --cask klean
brew uninstall --cask klean
```

## Note on Gatekeeper

Apps in this tap are open-source and ad-hoc signed. If macOS Gatekeeper flags first launch after installation:

```bash
xattr -dr com.apple.quarantine /Applications/Klean.app
```
