# Roadmap & Project Status

## Current Status: Beta (Pre-Release)

This project is currently in **beta/pre-release** status. It requires:
- iOS 27 (released September 14, 2026)
- Xcode 27
- Physical iPhone with Developer Mode enabled
- Network Extensions capability (requires paid Apple Developer account)

## Release Timeline

| Milestone | Status | Target |
|-----------|--------|--------|
| v0.30.0-beta | ✅ Completed | 2026-12-18 |
| v0.30.0 | ✅ Completed | 2026-12-18 |
| v0.30.1 | 🔄 In Progress | TBD |
| v1.0.0 | ⏳ Planned | Early 2027 |

## Known Issues

### Critical (Blocker)
- #20: Sign-in fails in Singapore with `unsupported_country_region_territory` error
- No official releases created on GitHub (0 releases despite code being available)

### High Priority
- #18: iPhone pairing fails with "Internal logic error: Connection was invalidated"
- Arabic text input support incomplete (Issue #11)

### Medium Priority
- Consider adding WireGuard build option for free Apple accounts (PR #19)
- IPv6 support verification
- Localization for non-English languages

## Development Environment

### Required Tools
```bash
# Install via Homebrew
brew install git python3 xcodegen ripgrep rust

# Install Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Install Xcode 27 (requires Apple Developer account)
# Download from https://developer.apple.com/xcode/
```

### Build Commands
```bash
# Quick build test
bash Scripts/build-macos.sh

# Run all tests
swift test
swift test --package-path Runtime

# Individual component tests
bash Scripts/test-bootstrap.py
```

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    Skydive for iOS                           │
├─────────────────────────────────────────────────────────────┤
│  SwiftUI + Metal UI Layer                                    │
│  ┌─────────────────────────────────────────────────────────┐│
│  │  WebRTC Communication Layer                             ││
│  │  - Audio streaming to OpenAI                            ││
│  │  - Screen capture (screenshots)                         ││
│  │  - Command delivery                                     ││
│  └─────────────────────────────────────────────────────────┘│
│                                                              │
│  CellUse Core Package (Swift Package)                         │
│  ├─ CellUse: Observation/Action protocol                    │
│  ├─ CellUseTunnel: Packet tunnel provider (optional)         │
│  └─ CellUseRuntime: PhoneProbe adapter                     │
│                                                              │
│  DeviceHub: Device communication bridge                     │
│  (embedded, checksum-verified patches)                      │
└─────────────────────────────────────────────────────────────┘
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development guidelines.

## Security Considerations

⚠️ **Important**: This app streams your screen and microphone to OpenAI.

- Review [Privacy](README.md#privacy-and-control) section before installing
- Only use with trusted devices
- Be aware of data sharing policies
- Review [Third-Party Notices](THIRD_PARTY_NOTICES.md) for dependencies

## Support

- ⭐ Star the repository if you find it useful
- 🐛 Report bugs via GitHub Issues (check existing issues first)
- 💬 Feature requests welcome via GitHub Discussions (coming soon)

## License

Apache License 2.0 - See [LICENSE](LICENSE) for details.

This is an unofficial project and is not endorsed by OpenAI or Apple.