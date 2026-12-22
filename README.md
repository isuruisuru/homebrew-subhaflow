# Homebrew Tap for SubhaFlow

Official Homebrew Cask tap for **[SubhaFlow](https://subhaflow.eacis.workers.dev)** — a fast, free, native macOS 14+ (Sonoma and newer, Apple Silicon & Intel) media player powered by **VLCKit 4** and **VideoToolbox** hardware decoding.

## Install

```bash
brew install --cask --no-quarantine isuruisuru/subhaflow/subhaflow
```

Or tap first:

```bash
brew tap isuruisuru/subhaflow
brew install --cask --no-quarantine subhaflow
```

> **Why `--no-quarantine`?**
> SubhaFlow is distributed completely free without a paid Apple Developer subscription (ad-hoc signed). Passing `--no-quarantine` lets macOS launch it cleanly on first open. If you installed without that flag, run:
> ```bash
> xattr -cr /Applications/SubhaFlow.app
> ```

## Upgrade

```bash
brew upgrade --cask --no-quarantine subhaflow
```

## Uninstall

```bash
brew uninstall --cask subhaflow
# Or also remove local preferences and SwiftData history:
brew uninstall --cask --zap subhaflow
```

## Links

- Website & Releases: https://subhaflow.eacis.workers.dev
- Licenses & Privacy (VLCKit LGPLv2.1+ / Sparkle 2 MIT): https://subhaflow.eacis.workers.dev/licenses
- Support & Feedback: chamodisuru@gmail.com
