# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed
- Sign-in explains OpenAI region refusals (#20).
- Phone setup shows the failure category when pairing or connecting fails (#18).
- The command panel explains why non-ASCII text is rejected (#11).

## [0.30.0] - 2026-12-18

### Added
- Version 0.30.0 release for iOS 27
- Build 73 with full production features

### Changed
- Improved Dynamic Island reply speed, reliability, and signal-to-noise (build 76)

### Fixed
- Removed unused AVConference receiver from Skydive iOS build
- Updated native iPhone transport dependencies

## [0.22.1] - 2026-12-18

### Added
- Screenshot capture and microphone diagnostics
- Better error reporting for device setup issues

## [0.1.0-alpha.2] - Previous Release

### Added
- Optional `CellUseTunnel` SwiftPM product with an embedded packet-tunnel provider
  and host connection controller.
- App-extension template, signing entitlements and standalone iOS host example
  for developers bundling the connection inside their own apps.
- IPv4 route validation, packet checksum/payload tests and unsigned iOS
  app/extension build checks.

### Security
- All patches are checksum-verified in `dependencies.json`

## [0.1.0-alpha.1] - 2026-09-28

### Added
- Initial developer preview, derived from Phone Probe build 20.
- Root `CellUse` Swift package: observation/action protocol, ordered runner,
  bounded input delivery, replay/freshness checks and redacted diagnostics.
- Separate `CellUseRuntime` Apple adapter with native session ownership checks,
  cancellation, screenshots and tap/swipe/US-ASCII input.
- Reference iOS app branded cell-use (build 21), including local VPN routing,
  pairing, ordinary/continued background work and scripted experiments.
- Pinned, checksum-verified DeviceHub/idevice transport patches and build scripts.

### License
- Apache-2.0 original source, retained upstream notices, setup and integration docs.

---

## Version History Summary

| Version | Build | Date | Key Features |
|---------|-------|------|--------------|
| 0.30.0 | 73 | 2026-12-18 | Production release for iOS 27 |
| 0.30.0 | 76 | 2026-12-18 | Dynamic Island improvements |
| 0.22.1 | - | 2026-12-18 | Screenshot capture & diagnostics |
| 0.1.0-alpha.2 | - | 2026-09-28 | CellUseTunnel, embedded tunnel |
| 0.1.0-alpha.1 | 21 | 2026-09-28 | Initial preview |

---

## Release Notes

See [GitHub Releases](https://github.com/JuanQuenga/skydive-ios/releases) for
detailed release notes and assets.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development guidelines.