# Pairling for Mac — Official Homebrew Tap & Releases

This repository distributes notarized macOS releases, EdDSA-signed Sparkle update feeds, and the official Homebrew Cask for [Pairling](https://pairling.dev).

## Install

### Direct DMG

Download the latest notarized `Pairling-<version>-<arch>.dmg` from [Releases](https://github.com/pairling/homebrew-tap/releases/latest), open it, and drag `Pairling.app` to `/Applications`.

### Homebrew Cask

```sh
brew install --cask pairling/tap/pairling
```

## Verify a Release

Every release publishes `SHA256SUMS.txt` alongside Developer ID-signed, Apple-notarized DMGs and EdDSA-signed Sparkle appcasts (routed through `https://pairling.dev/appcast.xml`).

```sh
shasum -a 256 -c SHA256SUMS.txt
codesign --verify --deep --strict /Applications/Pairling.app
spctl -a -vv --type execute /Applications/Pairling.app
```

Expected Apple Team Identifier: `965AVD34A3`.

## Support & Security

- Documentation & setup: [pairling.dev/docs](https://pairling.dev/docs)
- Privacy policy: [pairling.dev/privacy](https://pairling.dev/privacy)
- Support: [support@pairling.dev](mailto:support@pairling.dev)
- Security reports: see [SECURITY.md](SECURITY.md)
