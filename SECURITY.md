# Security Policy

Pairling connects your iPhone, iPad, and Apple Watch to AI coding agent sessions running on your Mac. We treat supply-chain integrity and local security boundaries as product-critical.

## Reporting a Vulnerability

Please report security issues privately:

- Use GitHub's **"Report a vulnerability"** (Security → Advisories) on this repository, or
- Email **security@pairling.dev** (or **support@pairling.dev**).

Please do not open public issues for security vulnerabilities. We aim to acknowledge reports within 72 hours.

## Distribution Guarantees

- Every `Pairling.app` bundle, embedded helper, Go `pairling-connectd`, vendored Python runtime, and DMG is Developer ID-signed and notarized by Apple (Team ID `965AVD34A3`).
- Sparkle 2 updates are delivered over HTTPS via `https://pairling.dev/appcast.xml` and verified against the embedded EdDSA public key before installation.
- Release artifacts include `SHA256SUMS.txt` and pinned dual-architecture checksums in `Casks/pairling.rb`.
- No third-party analytics or telemetry SDKs ship in the iOS or macOS applications.
